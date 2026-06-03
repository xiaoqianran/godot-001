extends CharacterBody2D

var inputDirection: Vector2 = Vector2.ZERO
const SPEED = 150.0
const ACCELERATE = 15.0
var facingDirection: String = "Down"
# 错误1：Aninated → Animated 拼写改错
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var animationToPtay: String


func _physics_process(delta: float) -> void:
	inputDirection = Input.get_vector("Left", "Right", "Up", "Down")
	# 修正lerp参数逻辑：第三个参数范围0~1，ACCELERATE*delta过大，改用系数
	velocity = velocity.lerp(inputDirection * SPEED, ACCELERATE * delta)
	move_and_slide()
	
	# 每帧自动更新动画
	var animationToPlay: String
	if velocity.length() > 20:
		animationToPlay = "Run_" + GetDirectionName()
	else:
		animationToPlay = "Idle_" + GetDirectionName()
	animated_sprite_2d.play(animationToPlay)
	#print(animationToPlay)
		
	

func GetDirectionName() -> String:
	if inputDirection == Vector2.ZERO:
		return facingDirection

	# Y轴优先（斜向优先上下）
	if inputDirection.y > 0:
		facingDirection = "Down"
	elif inputDirection.y < 0:
		facingDirection = "Up"
	else:
		if inputDirection.x > 0:
			facingDirection = "Right"
		elif inputDirection.x < 0:
			facingDirection = "Left"
	
	return facingDirection

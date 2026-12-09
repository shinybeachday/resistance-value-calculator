extends Node2D
var i_v: float = 0.0
var o_v: float = 0.0
var o_a: float = 0.0
var o2_a: float = 0.0
var result: float = 0.0
func _ready() -> void:
				%RT.add_theme_color_override("font_color", Color("#00FF88"))

func _process(delta: float) -> void:
	if i_v != 0.0 and o_v != 0.0 and o_a != 0.0:
		if %Out.selected == 0:
			o2_a = o_a/1000.0
		else:
			o2_a = o_a
		
		if i_v > o_v:
			result = (i_v - o_v) / o2_a
			%RT.add_theme_font_size_override("font_size", 64)
			%RT.add_theme_color_override("font_color", Color("#00FF88"))
			%RT.text = str(result) + "Ω"
		else:
			%RT.add_theme_font_size_override("font_size", 40)

			%RT.text = "Invalid input"
	else:
		%RT.add_theme_font_size_override("font_size", 40)

		%RT.text = "Enter a number"


func _on_in_voltage_text_changed(text: String) -> void:
	i_v = float(text)


func _on_out_voltage_text_changed(text: String) -> void:
	o_v = float(text)


func _on_out_current_text_changed(text: String) -> void:
	o_a = float(text)

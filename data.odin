package d3d11_demo

import "core:fmt"
import "core:math/rand"

row    : u32 : 6
column : u32 : 10

IMAGE_DATA: [row][column]u32

init_image_data :: proc() {
    for i in 0..<row {
        for j in 0..<column {
            IMAGE_DATA[i][j] = j*row*6
            IMAGE_DATA[i][j] <<=8//绿色渐变

            IMAGE_DATA[i][j] += i*row*6

            //IMAGE_DATA[i][j] <<=0//红色渐变
            //IMAGE_DATA[i][j] <<=8//绿色渐变
            //IMAGE_DATA[i][j] <<=16//蓝色渐变
            //IMAGE_DATA[i][j] <<=24//纯黑色
        }
    }
}
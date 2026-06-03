MEMORY {
    FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 1M
    RAM (rwx)  : ORIGIN = 0x20000000, LENGTH = 128K
}

/* Оголошуємо саме ту змінну, яку шукає компілятор */
__stack_start = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS {
    .text : {
        *(vtable)
        *(.text*)
        *(.rodata*)
    } > FLASH
}

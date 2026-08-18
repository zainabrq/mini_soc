#!/bin/bash

verilator --binary -j 0 -Wall \
    counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v \
    --top-module mini_soc_tb \
    --timing \
    --trace \
    --CFLAGS "-std=c++20"

if [ $? -ne 0 ]; then
    echo "Compilation failed"
    exit 1
fi

./obj_dir/Vmini_soc_tb

if [ $? -ne 0 ]; then
    echo "Simulation failed"
    exit 1
fi

gtkwave dump.vcd

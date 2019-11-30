From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Sat, 30 Nov 2019 03:07:44 +0000
Message-ID: <71195.c559907810@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-559907810
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still struggling with the includ error.
```
$ /nix/store/k1bj2ldn9572pdf3szq60k7iln45rjwz-gcc-wrapper-8.3.0/bin/c++ "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I/nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include" "-std=c++11" "-fno-exceptions" "-D__STDC_CONSTANT_MACROS" "-D__STDC_FORMAT_MACROS" "-D__STDC_LIMIT_MACROS" "-DLLVM_COMPONENT_AARCH64" "-DLLVM_COMPONENT_AMDGPU" "-DLLVM_COMPONENT_ARM" "-DLLVM_COMPONENT_ASMPARSER" "-DLLVM_COMPONENT_BITREADER" "-DLLVM_COMPONENT_BITWRITER" "-DLLVM_COMPONENT_HEXAGON" "-DLLVM_COMPONENT_INSTRUMENTATION" "-DLLVM_COMPONENT_IPO" "-DLLVM_COMPONENT_LINKER" "-DLLVM_COMPONENT_LTO" "-DLLVM_COMPONENT_MIPS" "-DLLVM_COMPONENT_MSP430" "-DLLVM_COMPONENT_NVPTX" "-DLLVM_COMPONENT_POWERPC" "-DLLVM_COMPONENT_RISCV" "-DLLVM_COMPONENT_SPARC" "-DLLVM_COMPONENT_SYSTEMZ" "-DLLVM_COMPONENT_WEBASSEMBLY" "-DLLVM_COMPONENT_X86" "-DNDEBUG" "-o" "/build/rustc-1.39.0-src/build/x86_64-unknown-linux-musl/stage0-codegen/x86_64-unknown-linux-musl/release/build/rustc_llvm-40f65fabdfc6e7e7/out/../rustllvm/PassWrapper.o" "-c" "../rustllvm/PassWrapper.cpp" -idirafter asdf -v
...
GNU C++11 (GCC) version 8.3.0 (x86_64-unknown-linux-musl)
	compiled by GNU C version 8.3.0, GMP version 6.1.2, MPFR version 4.0.2, MPC version 1.1.0, isl version isl-0.17.1-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
ignoring duplicate directory "/nix/store/9zg130vcrkz1rfrkjrxrh94wqgzgadr1-file-5.37/include"
ignoring duplicate directory "/nix/store/26n4hxnaw8rkfvw20f3v23cg2wyp32id-python-2.7.16/include"
ignoring duplicate directory "/nix/store/n6rwwc63pzxc03bphc8ac6fdkyxfwpgf-libffi-3.2.1-dev/include"
ignoring duplicate directory "/nix/store/djr3xbw4k3w8nm6qxv884vahfhw2szm5-musl-1.1.22-dev/include"
ignoring duplicate directory "/nix/store/khkpaayqdqzv5ja88jjwsi5zg07xk4jk-openssl-1.1.1d-dev/include"
ignoring duplicate directory "/nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include"
ignoring duplicate directory "/nix/store/5cjsn99jwpyfc03y1va0xdhwd12vs7di-ncurses-6.1-20190112-dev/include"
ignoring duplicate directory "/nix/store/kav11lvmpykhr8ikn4r1wzdhzl4330fq-zlib-1.2.11-dev/include"
ignoring nonexistent directory "/nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/../../../../x86_64-unknown-linux-musl/include"
ignoring duplicate directory "/nix/store/djr3xbw4k3w8nm6qxv884vahfhw2szm5-musl-1.1.22-dev/include"
ignoring nonexistent directory "asdf"
ignoring duplicate directory "/nix/store/djr3xbw4k3w8nm6qxv884vahfhw2szm5-musl-1.1.22-dev/include"
ignoring duplicate directory "/nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include"
  as it is a non-system directory that duplicates a system directory
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/9zg130vcrkz1rfrkjrxrh94wqgzgadr1-file-5.37/include
 /nix/store/26n4hxnaw8rkfvw20f3v23cg2wyp32id-python-2.7.16/include
 /nix/store/n6rwwc63pzxc03bphc8ac6fdkyxfwpgf-libffi-3.2.1-dev/include
 /nix/store/djr3xbw4k3w8nm6qxv884vahfhw2szm5-musl-1.1.22-dev/include
 /nix/store/khkpaayqdqzv5ja88jjwsi5zg07xk4jk-openssl-1.1.1d-dev/include
 /nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include
 /nix/store/5cjsn99jwpyfc03y1va0xdhwd12vs7di-ncurses-6.1-20190112-dev/include
 /nix/store/kav11lvmpykhr8ikn4r1wzdhzl4330fq-zlib-1.2.11-dev/include
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/../../../../include/c++/8.3.0
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/../../../../include/c++/8.3.0/x86_64-unknown-linux-musl
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/../../../../include/c++/8.3.0/backward
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/include
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/include
 /nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/lib/gcc/x86_64-unknown-linux-musl/8.3.0/include-fixed
End of search list.
GNU C++11 (GCC) version 8.3.0 (x86_64-unknown-linux-musl)
	compiled by GNU C version 8.3.0, GMP version 6.1.2, MPFR version 4.0.2, MPC version 1.1.0, isl version isl-0.17.1-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
Compiler executable checksum: 648f9d22571b7b9c46e5f05e2d3aee6f
In file included from /nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include/llvm-c/DataTypes.h:28,
                 from /nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include/llvm-c/Types.h:17,
                 from /nix/store/77cdrqqd7icjca7y91ivlrj9k9igaf1d-llvm-9.0.0/include/llvm-c/BitReader.h:22,
                 from ../rustllvm/rustllvm.h:1,
                 from ../rustllvm/PassWrapper.cpp:6:
/nix/store/68kld13k9h11lj13zk3il4x6fxncwxkh-gcc-8.3.0/include/c++/8.3.0/cmath:45:15: fatal error: math.h: No such file or directory
 #include_next <math.h>
               ^~~~~~~~
compilation terminated.
```

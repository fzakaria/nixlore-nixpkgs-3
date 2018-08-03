From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Fri, 03 Aug 2018 07:27:12 +0000
Message-ID: <17769.c410169347@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-410169347
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I still have the problem in a nix-shell with llvm_4/clang

I am trying to compile some out of tree ebpf extension but even with -stdinc, glibc headers (and zlib are still picked up). I am on nixos-unstable.
```
$ clang  -O2 -emit-llvm -nolibc -nostdinc -c test_ebpf_tc.c -v -I/home/teto/mptcp/build/include -I /home/teto/mptcp/build/arch/x86/include/generated/   -include /home/teto/mptcp/include/linux/kconfig.h -E >toto
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Selected GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
clang-5.0: warning: argument unused during compilation: '-nolibc' [-Wunused-command-line-argument]
 "/nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin/clang-5.0" -cc1 -triple x86_64-unknown-linux-gnu -E -disable-free -disable-llvm-verifier -discard-value-names -main-file-name test_ebpf_tc.c -mrelocation-model pic -pic-level 2 -mthread-model posix -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -momit-leaf-frame-pointer -v -dwarf-column-info -debugger-tuning=gdb -coverage-notes-file /home/teto/testbed/test_ebpf_tc.gcno -nostdsysteminc -nobuiltininc -resource-dir /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root -include /home/teto/mptcp/include/linux/kconfig.h -idirafter /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include -isystem /nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include -isystem /nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include -isystem /nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -isystem /nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include -isystem /nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include -isystem /nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -isystem /nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include -isystem /nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include -isystem /nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -D _FORTIFY_SOURCE=2 -I /home/teto/mptcp/build/include -I /home/teto/mptcp/build/arch/x86/include/generated/ -O2 -Wformat -Wformat-security -Werror=format-security -fdebug-compilation-dir /home/teto/testbed -ferror-limit 19 -fmessage-length 272 -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fobjc-runtime=gcc -fdiagnostics-show-option -fcolor-diagnostics -vectorize-loops -vectorize-slp -o - -x c test_ebpf_tc.c
clang -cc1 version 5.0.2 based upon LLVM 5.0.2 default target x86_64-unknown-linux-gnu
ignoring duplicate directory "/nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include"
ignoring duplicate directory "/nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include"
ignoring duplicate directory "/nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include"
ignoring duplicate directory "/nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include"
ignoring duplicate directory "/nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include"
ignoring duplicate directory "/nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include"
ignoring duplicate directory "/nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include"
ignoring duplicate directory "/nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /home/teto/mptcp/build/include
 /home/teto/mptcp/build/arch/x86/include/generated
 /nix/store/bknhdy2d2919ni794mnr7hy0warkwydl-llvm-4.0.1/include
 /nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/include
 /nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include
 /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include
 /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include
End of search list.

```

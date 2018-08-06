From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nostdinc/nolibc flags not respected in wrapper-cc
Date: Mon, 06 Aug 2018 02:38:54 +0000
Message-ID: <44530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44530
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kind of follow up on https://github.com/NixOS/nixpkgs/issues/17769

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
Even after unsetting NIX_TARGET_CFLAGS_COMPILE / NIX_CFLAGS_COMPILE,  glibc is still included:
```
#include "..." search starts here:
#include <...> search starts here:
/home/teto/mptcp/build/include
/home/teto/mptcp/build/arch/x86/include/generated
/nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include
End of search list.
```
It seems the libc is unconditionnaly included due to the https://github.com/NixOS/nixpkgs/blob/29387fbbe98c6ad0c554dd2ccfc81456b2ec5419/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L25

-> https://github.com/NixOS/nixpkgs/blob/29387fbbe98c6ad0c554dd2ccfc81456b2ec5419/pkgs/build-support/cc-wrapper/add-flags.sh#L34 call

Another possible issue is that the CC wrapper doesn't take care of clang nolibc flag https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-nolibc

I need to tackle this but editing cc-wrapper.sh means I have to rebuild everything. Is there a trick to test an alternative cc-wrapper without having to rebuild everything ?

### Steps to reproduce
Try clang -nostdinc -v on some files and check the "include" search list

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.09.git.9e2ab74 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/home/teto/nixpkgs`
```
cc  @abbradar @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44530

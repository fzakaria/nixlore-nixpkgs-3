From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang 3.5 linker failed
Date: Thu, 19 Feb 2015 08:03:59 +0000
Message-ID: <6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6449
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sample code: `hello.c`
```
#include <stdio.h>
int main() {
    printf("Hello World");
    return 0;
}
```
run `/nix/store/4w22i8zvvws0qxp5w4jhbk8b1bj8i0y9-clang-wrapper-3.5.0/bin/clang -v hello.c`
The problem is cannot find crtbegin.o,  cannot find -lgcc,  cannot find -lgcc_s
```
lang version 3.5.0 (tags/RELEASE_350/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
 "/nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/bin/clang-3.5" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -main-file-name hello.c -mrelocation-model static -mdisable-fp-elim -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -target-cpu x86-64 -v -dwarf-column-info -nostdsysteminc -resource-dir /nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/bin/../lib/clang/3.5.0 -idirafter /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/include -idirafter /nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/lib/gcc/*/*/include-fixed -internal-isystem /nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/bin/../lib/clang/3.5.0/include -fdebug-compilation-dir /home/demo -ferror-limit 19 -fmessage-length 80 -mstackrealign -fobjc-runtime=gcc -fdiagnostics-show-option -fcolor-diagnostics -o /tmp/hello-4799c7.o -x c hello.c
clang -cc1 version 3.5.0 based upon LLVM 3.5.0svn default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/lib/gcc/*/*/include-fixed"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/bin/../lib/clang/3.5.0/include
 /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/include
End of search list.
 "/nix/store/4w22i8zvvws0qxp5w4jhbk8b1bj8i0y9-clang-wrapper-3.5.0/bin/ld" --eh-frame-hdr -m elf_x86_64 -o a.out /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/lib/crt1.o /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/lib/crti.o crtbegin.o -L/nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/lib -L/nix/store/vyk32ah00zsm0bxmmnrzqpwwl3689mv6-clang-3.5.0/bin/../lib -dynamic-linker /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/lib/ld-linux-x86-64.so.2 /tmp/hello-4799c7.o -lgcc --as-needed -lgcc_s --no-as-needed -lc -lgcc --as-needed -lgcc_s --no-as-needed crtend.o /nix/store/211nv7bsm5nxblp9r5k3fmqf2y8yfg11-glibc-2.20/lib/crtn.o
/nix/store/dg0dxjgg1f9z7n1q9mhpdw8bvygj07a8-binutils-2.23.1/bin/ld: cannot find crtbegin.o: No such file or directory
/nix/store/dg0dxjgg1f9z7n1q9mhpdw8bvygj07a8-binutils-2.23.1/bin/ld: cannot find -lgcc
/nix/store/dg0dxjgg1f9z7n1q9mhpdw8bvygj07a8-binutils-2.23.1/bin/ld: cannot find -lgcc_s
clang-3.5: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6449

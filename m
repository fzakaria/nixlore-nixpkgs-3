From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang 3.5 cannot find C++ header files
Date: Mon, 16 Mar 2015 15:42:57 +0000
Message-ID: <6834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6834
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs commit: a00e19ceb96ed8ae2910b009c1ed79dff7167517 @ 5 Mar 2015

Sample code: `hello.cpp`
```
#include <iostream>
int main(int argc, char **argv) {
    std::cout << "Hello World" << std::endl;
    return 0;
}
```
Run `/nix/store/7hgqhdhwlsk3qlwx22l1a4ll8rx9hrzw-clang-wrapper-3.5.0/bin/clang++ -v hello.cpp`
The problem is `iostream` header file not found
```
clang version 3.5.0 (tags/RELEASE_350/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
Found candidate GCC installation: /nix/store/jrhjp66sdfv0pc95dwgdz2sly9hima23-gcc-4.8.4/lib/gcc/x86_64-unknown-linux-gnu/4.8.4
Found candidate GCC installation: /nix/store/jrhjp66sdfv0pc95dwgdz2sly9hima23-gcc-4.8.4/lib64/gcc/x86_64-unknown-linux-gnu/4.8.4
Selected GCC installation: /nix/store/jrhjp66sdfv0pc95dwgdz2sly9hima23-gcc-4.8.4/lib64/gcc/x86_64-unknown-linux-gnu/4.8.4
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/bin/clang-3.5" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -main-file-name hello.cpp -mrelocation-model static -mdisable-fp-elim -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -v -dwarf-column-info -nostdsysteminc -resource-dir /nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/bin/../lib/clang/3.5.0 -idirafter /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/include -idirafter /nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/lib/gcc/*/*/include-fixed -internal-isystem /nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/bin/../lib/clang/3.5.0/include -fdeprecated-macro -fdebug-compilation-dir /home/demo -ferror-limit 19 -fmessage-length 80 -mstackrealign -fobjc-runtime=gcc -fcxx-exceptions -fexceptions -fdiagnostics-show-option -fcolor-diagnostics -o /tmp/hello-83b60d.o -x c++ hello.cpp
clang -cc1 version 3.5.0 based upon LLVM 3.5.0svn default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/lib/gcc/*/*/include-fixed"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/ypcbdpgaqhgjcdw5z7sir2rc6fcv1ark-clang-3.5.0/bin/../lib/clang/3.5.0/include
 /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/include
End of search list.
hello.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^
1 error generated.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6834

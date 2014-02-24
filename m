From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Mon, 24 Feb 2014 21:12:19 +0000
Message-ID: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After deploying my NixOS machine with NixOps with `environment.systemPackages` containing `pkgs.llvmPackages.clang`, Clang fails to compile simple files after installation:
``` bash
[a@snake:~]$ cat test.c
int main() { return 42; }

[a@snake:~]$ clang -v test.c
clang version 3.4 (tags/RELEASE_34/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
Found candidate GCC installation: /nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2
Selected GCC installation: /nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2
 "/nix/store/5bw9l0mgdjnnb2gppiijx4c44i4n8d6r-clang-3.4/bin/clang-3.4" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -main-file-name test.c -mrelocation-model static -mdisable-fp-elim -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -v -resource-dir /nix/store/5bw9l0mgdjnnb2gppiijx4c44i4n8d6r-clang-3.4/bin/../lib/clang/3.4 -internal-isystem /usr/local/include -internal-isystem /nix/store/5bw9l0mgdjnnb2gppiijx4c44i4n8d6r-clang-3.4/bin/../lib/clang/3.4/include -internal-externc-isystem /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/include -fdebug-compilation-dir /home/a -ferror-limit 19 -fmessage-length 180 -mstackrealign -fobjc-runtime=gcc -fdiagnostics-show-option -fcolor-diagnostics -vectorize-slp -o /tmp/test-23f41f.o -x c test.c
clang -cc1 version 3.4 based upon LLVM 3.4svn default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/usr/local/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/5bw9l0mgdjnnb2gppiijx4c44i4n8d6r-clang-3.4/bin/../lib/clang/3.4/include
 /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18/include
End of search list.
 "/run/current-system/sw/bin/ld" --eh-frame-hdr -m elf_x86_64 -o a.out crt1.o crti.o /nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2/crtbegin.o -L/nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2 -L/nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2/../../../../lib64 -L/nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2/../../.. /tmp/test-23f41f.o -lgcc --as-needed -lgcc_s --no-as-needed -lc -lgcc --as-needed -lgcc_s --no-as-needed /nix/store/94l17wjg65wpkwcm4x51pr5dlvarip6a-gcc-4.8.2/lib/gcc/x86_64-unknown-linux-gnu/4.8.2/crtend.o crtn.o
/nix/store/dyb8q2dx4dnbxpajf9inycjh49mabmdy-binutils-2.23.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/dyb8q2dx4dnbxpajf9inycjh49mabmdy-binutils-2.23.1/bin/ld: cannot find crti.o: No such file or directory
clang-3.4: error: linker command failed with exit code 1 (use -v to see invocation)
```
I have not yet tested whether this is the case with earlier versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1830

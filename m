From: "Xaltonon" <Xaltonon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang++ works in nix-shell, but doesn't when installed into the user profile
Date: Fri, 10 Aug 2018 07:13:12 +0000
Message-ID: <44860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44860
X-GitHub-Login: Xaltonon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When used in nix-shell, `clang++` works perfectly and is able to produce working c++ binaries.  However, if it's installed with `nix-env -i clang`, it fails to compile a test c++ program.

### Steps to reproduce

Compile the following program:
```cpp
// hello.cpp
#include <iostream>

int main()
{
    std::cout << "hello\n";
}
```
`nix-shell -p clang --run "clang++ -v hello.cpp"`
```
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Selected GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin/clang-5.0" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -disable-free -disable-llvm-verifier -discard-value-names -main-file-name hello.cpp -mrelocation-model pic -pic-level 2 -mthread-model posix -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -momit-leaf-frame-pointer -v -dwarf-column-info -debugger-tuning=gdb -nostdsysteminc -resource-dir /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root -idirafter /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -isystem /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include -isystem /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0 -isystem /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root/include -O2 -Wformat -Wformat-security -Werror=format-security -fdeprecated-macro -fdebug-compilation-dir /home/user/dl -ferror-limit 19 -fmessage-length 94 -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fobjc-runtime=gcc -fcxx-exceptions -fexceptions -fdiagnostics-show-option -vectorize-loops -vectorize-slp -o /run/user/1000/hello-c1959f.o -x c++ hello.cpp
clang -cc1 version 5.0.2 based upon LLVM 5.0.2 default target x86_64-unknown-linux-gnu
ignoring duplicate directory "/nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include"
ignoring duplicate directory "/nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/pi0lr4cj88vig3s5bwl6dpnrvvpc9css-compiler-rt-5.0.2-dev/include
 /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0
 /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu
 /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root/include
 /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include
End of search list.
 "/nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/bin/ld" --eh-frame-hdr -m elf_x86_64 -o a.out /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/lib/crt1.o /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/lib/crti.o /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/crtbegin.o -L/nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/lib -L/nix/store/pw9l7c9girm5mkhzrll3rc7rfwzyiqgf-clang-5.0.2-lib/lib -L/nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0 -L/nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../lib64 -L/nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/../../.. -L/nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin/../lib -dynamic-linker /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/lib/ld-linux-x86-64.so.2 /run/user/1000/hello-c1959f.o -rpath /nix/store/9j8wqd410a46wgijmm89c3ynpaa0whka-shell/lib64 -rpath /nix/store/9j8wqd410a46wgijmm89c3ynpaa0whka-shell/lib -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/crtend.o /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/lib/crtn.o
```
Using `nix-env -i clang && clang++ -v hello.cpp`:
```
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0
Found candidate GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Selected GCC installation: /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/lwhakjfxvz93dswnwicxcmqr4p6ckiqc-clang-5.0.2/bin/clang-5.0" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -discard-value-names -main-file-name hello.cpp -mrelocation-model static -mthread-model posix -mdisable-fp-elim -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -v -dwarf-column-info -debugger-tuning=gdb -nostdsysteminc -resource-dir /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root -idirafter /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include -internal-isystem /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root/include -fdeprecated-macro -fdebug-compilation-dir /home/user/dl -ferror-limit 19 -fmessage-length 94 -fobjc-runtime=gcc -fcxx-exceptions -fexceptions -fdiagnostics-show-option -o /tmp/hello-a005be.o -x c++ hello.cpp
clang -cc1 version 5.0.2 based upon LLVM 5.0.2 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/sn0yjh2wcd7243chgb1yyz1vg26lis7g-clang-wrapper-5.0.2/resource-root/include
 /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include
End of search list.
hello.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^~~~~~~~~~
1 error generated.
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(user): `"nixos-18.03-18.03"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44860

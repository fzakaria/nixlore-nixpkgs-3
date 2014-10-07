From: "Eternity-Yarr" <Eternity-Yarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Tue, 07 Oct 2014 06:03:00 +0000
Message-ID: <1830.c58140966@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-58140966
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like clang is broken again.
I'm using  clang-wrapper-3.4.2.
```
$ clang -v hello.c 
clang version 3.4.2 (tags/RELEASE_34/dot2-final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
Found candidate GCC installation: /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib/gcc/x86_64-unknown-linux-gnu/4.8.3
Found candidate GCC installation: /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3
Selected GCC installation: /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3
 "/nix/store/pih660g02r227va37g2v3nkyi1h090vr-clang-3.4.2/bin/clang-3.4" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -disable-llvm-verifier -main-file-name hello.c -mrelocation-model static -mdisable-fp-elim -fmath-errno -masm-verbose -mconstructor-aliases -munwind-tables -fuse-init-array -target-cpu x86-64 -v -resource-dir /nix/store/pih660g02r227va37g2v3nkyi1h090vr-clang-3.4.2/bin/../lib/clang/3.4.2 -internal-isystem /usr/local/include -internal-isystem /nix/store/pih660g02r227va37g2v3nkyi1h090vr-clang-3.4.2/bin/../lib/clang/3.4.2/include -internal-externc-isystem /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/include -fdebug-compilation-dir /home/dvr/projects/ctest -ferror-limit 19 -fmessage-length 207 -mstackrealign -fobjc-runtime=gcc -fdiagnostics-show-option -fcolor-diagnostics -vectorize-slp -o /tmp/hello-7f9ed8.o -x c hello.c
clang -cc1 version 3.4.2 based upon LLVM 3.4.2 default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/usr/local/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/pih660g02r227va37g2v3nkyi1h090vr-clang-3.4.2/bin/../lib/clang/3.4.2/include
 /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/include
End of search list.
 "/home/dvr/.nix-profile/bin/ld" --eh-frame-hdr -m elf_x86_64 -o a.out crt1.o crti.o /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/crtbegin.o -L/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3 -L/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../../lib64 -L/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../.. /tmp/hello-7f9ed8.o -lgcc --as-needed -lgcc_s --no-as-needed -lc -lgcc --as-needed -lgcc_s --no-as-needed /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/crtend.o crtn.o
/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/bin/ld: cannot find crti.o: No such file or directory
clang-3.4: error: linker command failed with exit code 1 (use -v to see invocation)

```

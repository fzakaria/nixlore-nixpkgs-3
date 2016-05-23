From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emscripten
Date: Mon, 23 May 2016 03:21:57 +0000
Message-ID: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# issue description

using emscripten 1.36.4 (which i packaged myself but which is consitent with 1.35.4 in regards to this error) i can' compile xml.js on nixos 16.03. compiling xml.js on ubuntu with emscripten 1.36.4 works however.

question: what could cause this NixOS injection? i've tried to minimize PATH and other environment variables but the problem probably lies deeper in the way NixOS handles things.
# help

please advice where i could search next.
# steps to reproduce

emconfigure ../libxml2/configure --with-http=no --with-ftp=no --with-python=no --with-threads=no --with-debug

is supposed to set environment variables as CC/CXX which seems to work very well. however, when ./configure is executed it silently sneaks NixOS specific values into the toolchain:
```
[pid 30735] execve("/nix/store/n4zpfi4zzw10s2g91v1swkwq41v1afzz-coreutils-8.25/bin/cat", ["cat", 
"/nix/store/1yc1mxy0qa4dkybvckxdn58i87wmzc36-gcc-wrapper-5.3.0/nix-support/libc-ldflags-before"], 
[/* 124 vars */] <unfinished ...>
```
build/config.log:
```
configure:3582: $? = 0
configure:3571: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc -v >&5
emcc (Emscripten gcc/clang-like replacement + linker emulating GNU ld) 1.36.4
clang version 3.9.0  (emscripten 1.36.4 : 1.36.4)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/phd4xnam50rp46c1xncjnwn1wpy7zas8-emscripten-fastcomp-1.36.4
configure:3582: $? = 0
configure:3571: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc -V >&5
ERROR:root:no input files
note that input files without a known suffix are ignored, make sure your input files end with one of: ('.c', '.C', '.i', '.cpp', '.cxx', '.cc', '.c++', '.CPP', '.CXX', '.CC', '.C++', '.ii', '.m', '.mi', '.mm', '.mii', '/dev/null', '.bc', '.o', '.obj', '.lo', '.dylib', '.so', '.a', '.ll', '.h', '.hxx', '.hpp', '.hh', '.H', '.HXX', '.HPP', '.HH')
configure:3582: $? = 1
configure:3571: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc -qversion >&5
ERROR:root:no input files
note that input files without a known suffix are ignored, make sure your input files end with one of: ('.c', '.C', '.i', '.cpp', '.cxx', '.cc', '.c++', '.CPP', '.CXX', '.CC', '.C++', '.ii', '.m', '.mi', '.mm', '.mii', '/dev/null', '.bc', '.o', '.obj', '.lo', '.dylib', '.so', '.a', '.ll', '.h', '.hxx', '.hpp', '.hh', '.H', '.HXX', '.HPP', '.HH')
configure:3582: $? = 1
configure:3602: checking whether the C compiler works
configure:3624: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc    conftest.c  >&5
configure:3628: $? = 0
configure:3676: result: yes
configure:3679: checking for C compiler default output file name
configure:3681: result: a.out
configure:3687: checking for suffix of executables
configure:3694: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc -o conftest    conftest.c  >&5
configure:3698: $? = 0
configure:3720: result:
configure:3742: checking whether we are cross compiling
configure:3750: /nix/store/0llznkhcyyndfhwqah01i1zcdhqxrx0d-emscripten-1.36.4/share/emscripten/emcc -o conftest    conftest.c  >&5
/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld: cannot find crti.o: No such file or directory
/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld: cannot find crtbegin.o: No such file or directory
/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld: cannot find -lgcc
clang: error: linker command failed with exit code 1 (use -v to see invocation)
configure:3754: $? = 1
configure:3761: ./conftest
../libxml2/configure: line 3763: ./conftest: No such file or directory
configure:3765: $? = 127
configure:3772: error: in `/home/joachim/Desktop/projects/nlnet/xml.js/build':
configure:3774: error: cannot run C compiled programs.
If you meant to cross compile, use `--host'.
See `config.log' for more details

```
a more complete log can be found here:
- https://gist.github.com/qknight/cc64f6965b02971af290ad20b8215784
- https://gist.github.com/qknight/5d5b4fed3c10b1358d8476dbae335d6e
# strace

this strace shows that now **binutils-2.26-dev/bin/ld** is used for linking. normally that should just be **emcc** as it wraps the linking.

`
strace -s 234 -f emconfigure ../libxml2/configure --with-http=no --with-ftp=no --with-python=no --with-threads=no --with-debug

...
[pid 30725] execve("/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld", ["/nix/store/60a1aqx579bjff3c90cw0l1zwyj2qxhg-binutils-2.26-dev/bin/ld", "-dynamic-linker", "/nix/store/x4p1cj8hi8n3xw60hpd62bfd20fi2arl-glibc-2.23/lib/ld-linux-x86-64.so.2", "--eh-frame-hdr", "-m", "elf_x86_64", "-dynamic-linker", "/lib64/ld-linux-x86-64.so.2", "-o", "conftest", "crt1.o", "crti.o", "crtbegin.o", "/run/user/1000/conftest-d7e90f.o", "-lgcc", "--as-needed", "-lgcc_s", "--no-as-needed", "-lc", "-lgcc", "--as-needed", "-lgcc_s", "--no-as-needed", "crtend.o", "crtn.o", "-rpath", "/nix/store/rc6gvgn52z44v1x8sdmmyjc2lili492a-shell/lib64", "-rpath", "/nix/store/rc6gvgn52z44v1x8sdmmyjc2lili492a-shell/lib", "-L/nix/store/97aj51dl9jvn2qyjapi7m2v2gai9mp27-nodejs-4.3.1/lib", "-L/nix/store/g47gdl1h8mzixl9566dnjlwgwvgpyvkr-libtool-2.4.6-lib/lib", "-L/nix/store/x4p1cj8hi8n3xw60hpd62bfd20fi2arl-glibc-2.23/lib", "-L/nix/store/m2ir96lr7a9kmljl5whmndfwgxf291za-gcc-5.3.0-lib/lib", "-rpath", "/nix/store/x4p1cj8hi8n3xw60hpd62bfd20fi2arl-glibc-2.23/lib", "-rpath", "/nix/store/m2ir96lr7a9kmljl5whmndfwgxf291za-gcc-5.3.0-lib/lib"], [/\* 125 vars */]) = 0
`

the important parte of the strace with debugging enabled:
- https://lastlog.de/misc/strace-emscripten.txt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15636

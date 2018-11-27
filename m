From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reiserfsprogs doesn't cross compile
Date: Tue, 27 Nov 2018 18:31:03 +0000
Message-ID: <51132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51132
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
  9981 misc.c: In function 'prepare_dma_check':
  9982 misc.c:735:13: warning: In the GNU C Library, "minor" is defined
  9983  by <sys/sysmacros.h>. For historical compatibility, it is
  9984  currently defined by <sys/types.h> as well, but we plan to
  9985  remove this soon. To use "minor", include <sys/sysmacros.h>
  9986  directly. If you did not intend to use a system-defined macro
  9987  "minor", you should undefine it after including <sys/types.h>.
  9988   if ((rem = (minor(rdev) % 64)) != 0) {
  9989              ^~~~~~~~~~~~~~~~~~~~~~~~~~~
  9990   CC       parse_time.o
  9991   CC       progbar.o
  9992   AR       libmisc.a
  9993 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: ar: command not found
  9994 make[1]: *** [Makefile:245: libmisc.a] Error 127
  9995 make[1]: Leaving directory '/build/reiserfsprogs-3.6.24/lib'
  9996 make: *** [Makefile:284: all-recursive] Error 1
  9997 builder for '/nix/store/m32g8py78z5i9m1d8cq5w5a2fjaak94z-reiserfsprogs-3.6.24-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9998 error: build of '/nix/store/m32g8py78z5i9m1d8cq5w5a2fjaak94z-reiserfsprogs-3.6.24-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
  9996 [void@fermat:~/pi]$ cat ./reiserfsprogs.sh
  9997 #!/bin/sh
  9998 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.reiserfsprogs ' --\
       show-trace
  9999 
```
Similar to jfsuitls, ar path problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51132

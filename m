From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jfsutils doesn't cross compile
Date: Tue, 27 Nov 2018 17:36:38 +0000
Message-ID: <51126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51126
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
  9984 armv7l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I.. -I../include    -g -O2 -c logredo.c
  9985 armv7l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I.. -I../include    -g -O2 -c log_work.c
  9986 armv7l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I.. -I../include    -g -O2 -c log_read.c
  9987 armv7l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I.. -I../include    -g -O2 -c log_map.c
  9988 armv7l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I.. -I../include    -g -O2 -c fsckmsgdef.c
  9989 rm -f libfs.a
  9990 ar cru libfs.a fssubs.o unicode_to_utf8.o devices.o utilsubs.o super.o inode.o diskmap.o message.o uniupr.o jfs_endian.o open_by_label.o log_dump.o logform.o logredo.o log_work.o log_read.o log_map.o fsckmsgdef.o
  9991 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: ar: command not found
  9992 make[2]: *** [Makefile:211: libfs.a] Error 127
  9993 make[2]: Leaving directory '/build/jfsutils-1.1.15/libfs'
  9994 make[1]: *** [Makefile:260: all-recursive] Error 1
  9995 make[1]: Leaving directory '/build/jfsutils-1.1.15'
  9996 make: *** [Makefile:196: all] Error 2
  9997 builder for '/nix/store/1p120awq4l35vis7dfqdbbd16aa7xnpz-jfsutils-1.1.15-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9998 error: build of '/nix/store/1p120awq4l35vis7dfqdbbd16aa7xnpz-jfsutils-1.1.15-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
  9996 [void@fermat:~/pi]$ cat ./jfsutils.sh
  9997 #!/bin/sh
  9998 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.jfsutils ' --show-\
       trace
```
It's an ar problem, I guess we need a patch to fix the location of ar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51126

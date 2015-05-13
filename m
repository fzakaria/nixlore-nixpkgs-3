From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-bootstrap-tools-cross.nix build failure
Date: Wed, 13 May 2015 20:21:12 +0000
Message-ID: <7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7834
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing some recent commits in nixpkgs, related to cross-compilation, I was thinking that for example the armv7l boostrap-tools would build fine. It did not:

```
$ nix-build ./pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
...
armv7l-unknown-linux-gnueabi-gcc loadarchive.c -c -std=gnu99 -fgnu89-inline  -O2 -Wall -Werror -Winline -Wno-error=undef -Wundef -Wwrite-strings -fmerge-all-constants -frounding-math -g -Wstrict-prototypes         -DLOCALEDIR='"/nix/store/rvcdrsi2g2jfa8bkq6lczwhbssx6k6a0-glibc-2.21-armv7l-unknown-linux-gnueabi/lib/locale"' -DLOCALE_ALIAS_PATH='"/nix/store/rvcdrsi2g2jfa8bkq6lczwhbssx6k6a0-glibc-2.21-armv7l-unknown-linux-gnueabi/share/locale"' -Iprograms -I../include -I/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale  -I/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build  -I../sysdeps/unix/sysv/linux/arm  -I../sysdeps/arm/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/arm  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/arm/armv7/multiarch  -I../sysdeps/arm/armv7  -I../sysdeps/arm/armv6t2  -I../sysdeps/arm/armv6  -I../sysdeps/arm/include -I../sysdeps/arm  -I../sysdeps/wordsize-32  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/12635hl9nvdxlsbzq0yipyxs54cryjjb-gcc-4.8.4-armv7l-unknown-linux-gnueabi-stage-static/lib/gcc/armv7l-unknown-linux-gnueabi/4.8.4/include -isystem /nix/store/12635hl9nvdxlsbzq0yipyxs54cryjjb-gcc-4.8.4-armv7l-unknown-linux-gnueabi-stage-static/lib/gcc/armv7l-unknown-linux-gnueabi/4.8.4/include-fixed -isystem /nix/store/xd91znn8ymrbww8v814qj2v8icf9chzb-linux-headers-3.12.32/include  -D_LIBC_REENTRANT -include /tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/libc-modules.h -DMODULE_NAME=libc -include ../include/libc-symbols.h       -o /tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale/loadarchive.o -MD -MP -MF /tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale/loadarchive.o.dt -MT /tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale/loadarchive.o
loadarchive.c:128:1: error: function declaration isn't a prototype [-Werror=strict-prototypes]
 open_locale_archive ()
 ^
cc1: all warnings being treated as errors
../o-iterator.mk:9: recipe for target '/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale/loadarchive.o' failed
make[2]: *** [/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/build/locale/loadarchive.o] Error 1
make[2]: Leaving directory '/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/glibc-2.21/locale'
Makefile:213: recipe for target 'locale/subdir_lib' failed
make[1]: *** [locale/subdir_lib] Error 2
make[1]: Leaving directory '/tmp/nix-build-glibc-2.21-armv7l-unknown-linux-gnueabi.drv-0/glibc-2.21'
```

(It's the same error for armv5tel and armv6l.)

I'm on master, commit 6e8d1f84f229bc481b2c0aafdeac986f4f3deb8c.

What am I missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7834

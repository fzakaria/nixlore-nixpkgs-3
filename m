From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Sun, 13 Dec 2026 19:19:54 +0000
Message-ID: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213191954.rmAgTRbnIzJTiuVGI_35H4gVqAAE0iSHFxz-B44I7eU@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Build `glibc.passthru.tests.withCheck` on aarch64-linux or powerpc64-linux.

Glibc versions attempted on top of f13cc2263db2091fb4650f8029eb334455cbde33 (nixos-unstable from afew days ago)

- 2.44-57 (version at that point)
- 2.44-94 (version on `staging`)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

powerpc64-linux:
```console
make  subdir=assert -C assert ..=../ tests
make[3]: Entering directory '/build/glibc-2.44/assert'
gcc test-assert.c -c -std=gnu11 -fgnu89-inline  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -Wstrict-prototypes -Wold-sty
le-definition -Wfree-labels -Wmissing-parameter-name -fmath-errno  -mlong-double-128  -fPIE          -I../include -I/build/glibc-2.44/build/assert  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/be  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/f
pu  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/unix/sysv/linux/powerpc  -I../sysdeps/powerpc/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../sy
sdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/powerpc  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/powerpc/powerpc64/be/power4/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4/fpu  -I../sysdeps/powerpc/powerpc64/fpu  -I../sysdep
s/powerpc/powerpc64/be/power4/multiarch  -I../sysdeps/powerpc/powerpc64/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4  -I../sysdeps/powerpc/powerpc64/power4  -I../sysdeps/powerpc/power4  -I../sysdeps/powerpc/powerpc64/be/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/b
e/fpu  -I../sysdeps/powerpc/powerpc64/be/multiarch  -I../sysdeps/powerpc/powerpc64/be  -I../sysdeps/powerpc/powerpc64  -I../sysdeps/wordsize-64  -I../sysdeps/powerpc/fpu  -I../sysdeps/powerpc  -I../sysdeps/ieee754/ldbl-128ibm/include -I../sysdeps/ieee754/ldbl-128ibm  -I../s
ysdeps/ieee754/ldbl-opt  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/i
nclude -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/include-fixed -isystem /nix/store/jc5k36n0lg73h0lpgbffn4md9xxghvgl-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/build/libc-mo
dules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/glibc-2.44/build/assert/test-assert.o -MD -MP -MF /build/glibc-2.44/build/assert/test-assert.o.dt -MT /build/glibc-2.44/build/assert/test-assert.o
gcc tst-jisx0213-progress.c -c -std=gnu11 -fgnu89-inline  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -Wstrict-prototypes
 -Wold-style-definition -Wfree-labels -Wmissing-parameter-name -fmath-errno  -mlong-double-128  -fPIE          -I../include -I/build/glibc-2.44/build/iconvdata  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/be  -I../sysdeps/unix/sysv/linux/powerp
c/powerpc64/fpu  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/unix/sysv/linux/powerpc  -I../sysdeps/powerpc/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pth
read  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/powerpc  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/powerpc/powerpc64/be/power4/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4/fpu  -I../sysdeps/powerpc/powerpc64/fpu
  -I../sysdeps/powerpc/powerpc64/be/power4/multiarch  -I../sysdeps/powerpc/powerpc64/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4  -I../sysdeps/powerpc/powerpc64/power4  -I../sysdeps/powerpc/power4  -I../sysdeps/powerpc/powerpc64/be/fpu/multiarch  -I../sysdeps/powerp
c/powerpc64/be/fpu  -I../sysdeps/powerpc/powerpc64/be/multiarch  -I../sysdeps/powerpc/powerpc64/be  -I../sysdeps/powerpc/powerpc64  -I../sysdeps/wordsize-64  -I../sysdeps/powerpc/fpu  -I../sysdeps/powerpc  -I../sysdeps/ieee754/ldbl-128ibm/include -I../sysdeps/ieee754/ldbl-1
28ibm  -I../sysdeps/ieee754/ldbl-opt  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabie
lfv1/16.2.0/include -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/include-fixed -isystem /nix/store/jc5k36n0lg73h0lpgbffn4md9xxghvgl-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/
build/libc-modules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/glibc-2.44/build/iconvdata/tst-jisx0213-progress.o -MD -MP -MF /build/glibc-2.44/build/iconvdata/tst-jisx0213-progress.o.dt -MT /build/glibc-2.44/build
/iconvdata/tst-jisx0213-progress.o
gcc test-assert-2.c -c -std=gnu11 -fgnu89-inline  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -Wstrict-prototypes -Wold-s
tyle-definition -Wfree-labels -Wmissing-parameter-name -fmath-errno  -mlong-double-128  -fPIE          -I../include -I/build/glibc-2.44/build/assert  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/be  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64
/fpu  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/unix/sysv/linux/powerpc  -I../sysdeps/powerpc/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../
sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/powerpc  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/powerpc/powerpc64/be/power4/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4/fpu  -I../sysdeps/powerpc/powerpc64/fpu  -I../sysd
eps/powerpc/powerpc64/be/power4/multiarch  -I../sysdeps/powerpc/powerpc64/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4  -I../sysdeps/powerpc/powerpc64/power4  -I../sysdeps/powerpc/power4  -I../sysdeps/powerpc/powerpc64/be/fpu/multiarch  -I../sysdeps/powerpc/powerpc64
/be/fpu  -I../sysdeps/powerpc/powerpc64/be/multiarch  -I../sysdeps/powerpc/powerpc64/be  -I../sysdeps/powerpc/powerpc64  -I../sysdeps/wordsize-64  -I../sysdeps/powerpc/fpu  -I../sysdeps/powerpc  -I../sysdeps/ieee754/ldbl-128ibm/include -I../sysdeps/ieee754/ldbl-128ibm  -I..
/sysdeps/ieee754/ldbl-opt  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0
/include -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/include-fixed -isystem /nix/store/jc5k36n0lg73h0lpgbffn4md9xxghvgl-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/build/libc-
modules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/glibc-2.44/build/assert/test-assert-2.o -MD -MP -MF /build/glibc-2.44/build/assert/test-assert-2.o.dt -MT /build/glibc-2.44/build/assert/test-assert-2.o
gcc bug-iconv3.c -c -std=gnu11 -fgnu89-inline  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -Wstrict-prototypes -Wold-styl
e-definition -Wfree-labels -Wmissing-parameter-name -fmath-errno  -mlong-double-128  -fPIE          -I../include -I/build/glibc-2.44/build/iconvdata  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/be  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64
/fpu  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/unix/sysv/linux/powerpc  -I../sysdeps/powerpc/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../
sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/powerpc  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/powerpc/powerpc64/be/power4/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4/fpu  -I../sysdeps/powerpc/powerpc64/fpu  -I../sysd
eps/powerpc/powerpc64/be/power4/multiarch  -I../sysdeps/powerpc/powerpc64/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4  -I../sysdeps/powerpc/powerpc64/power4  -I../sysdeps/powerpc/power4  -I../sysdeps/powerpc/powerpc64/be/fpu/multiarch  -I../sysdeps/powerpc/powerpc64
/be/fpu  -I../sysdeps/powerpc/powerpc64/be/multiarch  -I../sysdeps/powerpc/powerpc64/be  -I../sysdeps/powerpc/powerpc64  -I../sysdeps/wordsize-64  -I../sysdeps/powerpc/fpu  -I../sysdeps/powerpc  -I../sysdeps/ieee754/ldbl-128ibm/include -I../sysdeps/ieee754/ldbl-128ibm  -I..
/sysdeps/ieee754/ldbl-opt  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0
/include -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/include-fixed -isystem /nix/store/jc5k36n0lg73h0lpgbffn4md9xxghvgl-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/build/libc-
modules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/glibc-2.44/build/iconvdata/bug-iconv3.o -MD -MP -MF /build/glibc-2.44/build/iconvdata/bug-iconv3.o.dt -MT /build/glibc-2.44/build/iconvdata/bug-iconv3.o
test-assert-c++-variadic.cc -c -I/build/glibc-2.44/build/  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -mlong-double-128 
 -fPIE        -I../include -I/build/glibc-2.44/build/assert  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/be  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64/fpu  -I../sysdeps/unix/sysv/linux/powerpc/powerpc64  -I../sysdeps/unix/sysv/linux/wordsi
ze-64  -I../sysdeps/unix/sysv/linux/powerpc  -I../sysdeps/powerpc/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/powerpc  -
I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/powerpc/powerpc64/be/power4/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/power4/fpu  -I../sysdeps/powerpc/powerpc64/fpu  -I../sysdeps/powerpc/powerpc64/be/power4/multiarch  -I../sysdeps/powerpc/powerpc64/multiarch  -I..
/sysdeps/powerpc/powerpc64/be/power4  -I../sysdeps/powerpc/powerpc64/power4  -I../sysdeps/powerpc/power4  -I../sysdeps/powerpc/powerpc64/be/fpu/multiarch  -I../sysdeps/powerpc/powerpc64/be/fpu  -I../sysdeps/powerpc/powerpc64/be/multiarch  -I../sysdeps/powerpc/powerpc64/be  
-I../sysdeps/powerpc/powerpc64  -I../sysdeps/wordsize-64  -I../sysdeps/powerpc/fpu  -I../sysdeps/powerpc  -I../sysdeps/ieee754/ldbl-128ibm/include -I../sysdeps/ieee754/ldbl-128ibm  -I../sysdeps/ieee754/ldbl-opt  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I..
/sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc64-unknown-linux-gnuabielfv1/16.2.0/include -isystem /nix/store/bpw6h8j5xig3g3fpri2nd01650rfvd6m-xgcc-16.2.0/lib/gcc/powerpc
64-unknown-linux-gnuabielfv1/16.2.0/include-fixed -isystem /nix/store/jc5k36n0lg73h0lpgbffn4md9xxghvgl-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/build/libc-modules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.h  -DPIC     -DTOP_NAM
ESPACE=glibc -o /build/glibc-2.44/build/assert/test-assert-c++-variadic.o -MD -MP -MF /build/glibc-2.44/build/assert/test-assert-c++-variadic.o.dt -MT /build/glibc-2.44/build/assert/test-assert-c++-variadic.o
/nix/store/7xbgax7mxgpnx8bxqy3mhrs3g661phv0-bootstrap-tools/bin/bash: line 1: test-assert-c++-variadic.cc: command not found
make[3]: *** [../o-iterator.mk:9: /build/glibc-2.44/build/assert/test-assert-c++-variadic.o] Error 127
```
aarch64-linux: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7747768400

### Additional context

If #600742 gets merged, this'll block the default stdenv on those platform.

Full build logs (powerpc64-linux):

- [glibc-2.44-57.drv.log](https://github.com/user-attachments/files/36292765/glibc-2.44-57.drv.log)
- [glibc-2.44-94.drv.log](https://github.com/user-attachments/files/36292768/glibc-2.44-94.drv.log)

This seems to be the first C++ file that the build runs into, and `g++` w/ `-static` is deemed to not be usable enough by the configure script, so `CXX` gets unset?

(powerpc64-linux):
```
configure:4306: checking whether g++ -std=gnu++11 can link programs
configure:4330: g++ -std=gnu++11 -o conftest -g -O2   conftest.cpp  >&5
configure:4330: $? = 0
configure:4356: g++ -std=gnu++11 -o conftest -g -O2   -static conftest.cpp  >&5
/nix/store/qsmaxqvj358wyz8f3bm6p3yvcimnwfwd-binutils-2.46/bin/ld.bfd: cannot find -lm: No such file or directory
/nix/store/qsmaxqvj358wyz8f3bm6p3yvcimnwfwd-binutils-2.46/bin/ld.bfd: have you installed the static version of the m library ?
/nix/store/qsmaxqvj358wyz8f3bm6p3yvcimnwfwd-binutils-2.46/bin/ld.bfd: cannot find -lc: No such file or directory
/nix/store/qsmaxqvj358wyz8f3bm6p3yvcimnwfwd-binutils-2.46/bin/ld.bfd: have you installed the static version of the c library ?
collect2: error: ld returned 1 exit status
configure:4356: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "GNU C Library"
| #define PACKAGE_TARNAME "glibc"
| #define PACKAGE_VERSION "(see version.h)"
| #define PACKAGE_STRING "GNU C Library (see version.h)"
| #define PACKAGE_BUGREPORT "https://sourceware.org/bugzilla/"
| #define PACKAGE_URL "https://www.gnu.org/software/glibc/"
| #define PKGVERSION "(GNU libc) "
| #define REPORT_BUGS_TO "<https://www.gnu.org/software/libc/bugs.html>"
| /* end confdefs.h.  */
| 
| #include <iostream>
| 
| int
| main()
| {
|   std::cout << "Hello, world!";
|   return 0;
| }
| 
configure:4375: result: no
```
### System metadata

 - system: `"powerpc64-linux"`
 - host os: `Linux 7.3.3+deb14-powerpc64, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/puna/Development/nixpkgs`

### Notify maintainers

@Ma27 @ConnorBaker @balsoft @andir @pyrox0

Not a maintainer, but this variant of the package was introduced (and #600742 is being worked on) by @joaosreis. Maybe you have an idea, since you prolly looked at this code & the test stuff the most?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601978

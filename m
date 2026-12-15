From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Tue, 15 Dec 2026 19:50:39 +0000
Message-ID: <601978.c7747768400@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7747768400
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215195039.UamlaP618GEYG1iIGfBSe58cukCvsEHlgIGamToG06w@z>

For something more supported: Exact same failure on aarch64-linux.

```
test-assert-c++-variadic.cc -c -I/build/glibc-2.44/build/  -g -O2 -Wall -Wwrite-strings -Wundef -Wimplicit-fallthrough -Werror -fmerge-all-constants -frounding-math -ftrapping-math -fstack-protector-strong -fno-common -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3   -fPIE        -I.
./include -I/build/glibc-2.44/build/assert  -I/build/glibc-2.44/build  -I../sysdeps/unix/sysv/linux/aarch64  -I../sysdeps/aarch64/nptl  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysde
ps/pthread  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/aarch64/fpu  -I../sysdeps/aarch64/multiarch  -I../sysdeps/aarch64  -I../sysdeps/wordsize-64  -I../sysdeps/ieee754/ldbl-128  -I../sysdeps/ieee754
/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/gr874dqzbcmbsbx7004fj7syjigr1l0v-xgcc-16.2.0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include -isystem /nix/store/gr874dqzbcmbsbx7004fj7syjigr
1l0v-xgcc-16.2.0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include-fixed -isystem /nix/store/qa93hl8d181lkf8r2g2qp9b83yr00w2g-linux-headers-7.3/include -D_LIBC_REENTRANT -include /build/glibc-2.44/build/libc-modules.h -DMODULE_NAME=testsuite -include ../include/libc-symbols.
h  -DPIC     -DTOP_NAMESPACE=glibc -o /build/glibc-2.44/build/assert/test-assert-c++-variadic.o -MD -MP -MF /build/glibc-2.44/build/assert/test-assert-c++-variadic.o.dt -MT /build/glibc-2.44/build/assert/test-assert-c++-variadic.o
/nix/store/ki4g5pbmqcs07mwrxmvik6dpnzyx3z4c-bootstrap-tools/bin/bash: line 1: test-assert-c++-variadic.cc: command not found
make[3]: *** [../o-iterator.mk:9: /build/glibc-2.44/build/assert/test-assert-c++-variadic.o] Error 127
```

```
puna@Zuki:~/devel/nixpkgs
↪ /nix/store/g4sxw0syi6b5vxr5s1qfixdnhp72iv5y-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libgcc_s.so
/nix/store/s753249zzqm7nfi7295286j0frgq9xzw-bootstrap-stage0-glibc-bootstrap-tools/lib/libgcc_s.so

puna@Zuki:~/devel/nixpkgs
↪ /nix/store/g4sxw0syi6b5vxr5s1qfixdnhp72iv5y-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libstdc++.so
/nix/store/1l2az25rbsxkasg3hndry7gdl52iznrv-xgcc-16.2.0-lib/lib/libstdc++.so
```

> haven't looked too deeply there, maybe related to x86_64-linux now using the minimal-bootstrap route…

More suspicious of this being the case…

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc build fails on staging
Date: Tue, 29 Jan 2019 04:32:58 +0000
Message-ID: <54870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54870
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
...
gcc dngettext.c -c -std=gnu11 -fgnu89-inline  -O2 -Wall -Werror -Wundef -Wwrite-strings -fmerge-all-constants -fno-stack-protector -frounding-math -g -Wstrict-prototypes -Wold-style-definition      -ftls-model=initial-exec      -I../include -I/build/build/intl  -I/build/build  -I../sysdeps/unix/sysv/linux/x86_64/64  -I../sysdeps/unix/sysv/linux/x86_64  -I../sysdeps/unix/sysv/linux/x86  -I../sysdeps/x86/nptl  -I../sysdeps/unix/sysv/linux/wordsize-64  -I../sysdeps/x86_64/nptl  -I../sysdeps/unix/sysv/linux/include -I../sysdeps/unix/sysv/linux  -I../sysdeps/nptl  -I../sysdeps/pthread  -I../sysdeps/gnu  -I../sysdeps/unix/inet  -I../sysdeps/unix/sysv  -I../sysdeps/unix/x86_64  -I../sysdeps/unix  -I../sysdeps/posix  -I../sysdeps/x86_64/64  -I../sysdeps/x86_64/fpu/multiarch  -I../sysdeps/x86_64/fpu  -I../sysdeps/x86/fpu/include -I../sysdeps/x86/fpu  -I../sysdeps/x86_64/multiarch  -I../sysdeps/x86_64  -I../sysdeps/x86  -I../sysdeps/ieee754/float128  -I../sysdeps/ieee754/ldbl-96/include -I../sysdeps/ieee754/ldbl-96  -I../sysdeps/ieee754/dbl-64/wordsize-64  -I../sysdeps/ieee754/dbl-64  -I../sysdeps/ieee754/flt-32  -I../sysdeps/wordsize-64  -I../sysdeps/ieee754  -I../sysdeps/generic  -I.. -I../libio -I. -nostdinc -isystem /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/../lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include -isystem /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/../lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed -isystem /nix/store/3ycbqy2b9f8sr2jmbmly08lcpqr4klwh-linux-headers-4.19.16/include  -D_LIBC_REENTRANT -include /build/build/libc-modules.h -DMODULE_NAME=libc -include ../include/libc-symbols.h  -DPIC     -DTOP_NAMESPACE=glibc -D'LOCALEDIR="/nix/store/0vn8qbd0d5fn0jwgbsdxbi1wgwikfniv-glibc-2.27/share/locale"' -D'LOCALE_ALIAS_PATH="/nix/store/0vn8qbd0d5fn0jwgbsdxbi1wgwikfniv-glibc-2.27/share/locale"' -o /build/build/intl/dngettext.o -MD -MP -MF /build/build/intl/dngettext.o.dt -MT /build/build/intl/dngettext.o
Makefile:45: recipe for target '/build/build/intl/plural.c' failed
make[2]: *** [/build/build/intl/plural.c] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/glibc-2.27/intl'
Makefile:215: recipe for target 'intl/subdir_lib' failed
make[1]: *** [intl/subdir_lib] Error 2
make[1]: Leaving directory '/build/glibc-2.27'
Makefile:9: recipe for target 'all' failed
make: *** [all] Error 2
builder for '/nix/store/5j2k7vs8qirldk04xvph2b9ll7gdiai8-glibc-2.27.drv' failed with exit code 2
cannot build derivation '/nix/store/0zp77zbwpc0hbmli3b91bs0hvynz34jd-bootstrap-stage3-gcc-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dx48rmz00cppnnc8a2kbbf4xjh5kzxcs-bootstrap-stage4-gcc-wrapper-7.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/adc52gc67sfdvhdvlfs2g1x1k58k1kqk-cmake-3.12.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/acgsg7nhlh6ahqb6xfxmla86nhp61hy1-gcc-wrapper-7.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s1b98bl3vjssqlb5x9rbzb022c2a2zda-glibc-iconv-2.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pirks8mn49xqpfcvy673xdrkarz1pjj1-perl-5.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q7isp0qmr63xl26qy6cl1nnvsmjx0vw0-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r9s60kj2p3998m95rk7l5lla4r51vhsv-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/izmvn70j0zr655z80x68gaqacfd1j4pv-nix-2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/izmvn70j0zr655z80x68gaqacfd1j4pv-nix-2.2.drv' failed
```

### Steps to reproduce

rebuild from staging branch (2b59e4edd6b3949e3a39dac8ee0fc111e1d8d788)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.8291376 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1829.0396345b794, nixos-hardware, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54870

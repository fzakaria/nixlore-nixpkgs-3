From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation for perl fails, preventing cmake to be built (armv6l-unknown-linux-gnueabihf)
Date: Tue, 14 Jan 2020 21:01:56 +0000
Message-ID: <77699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77699
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The perl package fails to build against the armv6l-unknown-linux-gnueabihf target.

Possibly some argument list is too long? I can't figure out what exactly is causing this error.

**To Reproduce**

Steps to reproduce the behavior:
1. Create a file with the following content:
`shell.nix`
```
with import ./nixpkgs {
  crossSystem = {
    config = "armv6l-unknown-linux-gnueabihf";
  };
};

mkShell {
  buildInputs = [ cmake ];
}
```
where the nixpkgs is pointed to the staging branch of nixpkgs (currently 748c42b4f333b59a6c316e47f646ce5bfefcf90b).
2. Run `nix-shell shell.nix`
3. Wait for everything to build. This is the part of the build log that fails:

Alternative steps to reproduce:

1. `nix-shell ./nixpkgs -A pkgsCross.raspberryPi.perl --pure` <- where nixpkgs is latest staging
1. `mkdir perl && cd perl`
1. `unpackPhase`
1. `cd perl-5.30.1`
1. `configurePhase`

Build log
```
these derivations will be built:
  /nix/store/pld0kxp4xi9zqz8zb092927hw096gf6k-perl-5.30.1-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/2j260fl6f8agdqla4xwpnyf5zsdizkdg-openssl-1.1.1d-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/nhlhyb4h2ywqgdbrxqx05jcnx8fjl8l3-gettext-0.20.1-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/yr58fxax4yimci06zppzd82akwx9w3fm-cracklib-2.9.7-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/973dka1s8q0d6vcsrr5131hg7440vkfw-linux-pam-1.3.1-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/8libbbwc7a79ya5r22w7kqhlgrr7lasx-shadow-4.8-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/i4myvq7rsf4bc2ig8rb7qyja0fqqajds-util-linux-2.33.2-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/s306gh1020vzhs8s946v0mnc5qzykmw8-e2fsprogs-1.45.4-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/x8681gz4nszfbrmxc6fmmbhykyr5w7rm-sharutils-4.15.2-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/623fn8h9cqclwpki7sd2xyrgpk2jpb3m-libarchive-3.4.0-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/ljwdzsf73n8z4q36fsshpgbjjwqsmklh-libssh2-1.9.0-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/w445a0g77vh6w5bn3dflvr1f1hnvimbr-libkrb5-1.17-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/z9raa0gzn2zp63f7f9crb5yyr7wi9p5q-nghttp2-1.40.0-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/hg2zv60m8j6s15zadmzlfy2lsr1q5rl7-curl-7.67.0-armv6l-unknown-linux-gnueabihf.drv
  /nix/store/iwm34xvnydf5r6i7i8q7b01xjyzjycl9-cmake-3.16.2-armv6l-unknown-linux-gnueabihf.drv
building '/nix/store/nhlhyb4h2ywqgdbrxqx05jcnx8fjl8l3-gettext-0.20.1-armv6l-unknown-linux-gnueabihf.drv'...
building '/nix/store/pld0kxp4xi9zqz8zb092927hw096gf6k-perl-5.30.1-armv6l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/xpx6ar0hrhw8x8wg8cqnqdc1z9i5b4id-gettext-0.20.1.tar.gz
unpacking sources
unpacking source archive /nix/store/qpz1jh92yydifln8zdaar0ndlmzfb4lm-perl-5.30.1.tar.gz
source root is perl-5.30.1
unpacking source archive /nix/store/7f573vcjgw92bmam1g564rl5kp5sl16q-ba90816ef2c24dc06fd6cd2c854abcfa1aae00a3.tar.gz
setting SOURCE_DATE_EPOCH to timestamp 1573389456 of file perl-5.30.1/pod/perldelta.pod
patching sources
applying patch /nix/store/s9zbqpic1438lz9n7f2jhgdmkgxixirc-no-sys-dirs-5.29.patch
patching file Configure
Hunk #1 succeeded at 108 (offset 2 lines).
Hunk #2 succeeded at 1423 with fuzz 1 (offset 94 lines).
Hunk #3 succeeded at 1437 with fuzz 1 (offset 97 lines).
Hunk #4 succeeded at 1477 with fuzz 1 (offset 100 lines).
Hunk #5 succeeded at 2533 (offset 103 lines).
Hunk #6 succeeded at 5024 (offset 105 lines).
Hunk #7 succeeded at 8848 (offset 265 lines).
Hunk #8 succeeded at 20949 (offset 1071 lines).
patching file ext/Errno/Errno_pm.PL
patching file hints/freebsd.sh
Hunk #1 succeeded at 127 (offset 8 lines).
patching file hints/linux.sh
Hunk #2 succeeded at 186 with fuzz 1 (offset 27 lines).
Hunk #3 succeeded at 263 (offset -59 lines).
applying patch /nix/store/rfzcb6kjkpz91fj8qnigp6c0clyc0da0-MakeMaker-cross.patch
patching file cpan/ExtUtils-MakeMaker/lib/ExtUtils/MakeMaker.pm
Hunk #1 succeeded at 1337 (offset 70 lines).
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./cnf/config.sub
source root is gettext-0.20.1
Updating Autotools / GNU config script to a newer upstream version: ./cnf/config.guess
configuring
setting SOURCE_DATE_EPOCH to timestamp 1557674056 of file gettext-0.20.1/gettext-tools/po/ChangeLog
patching sources
applying patch /nix/store/p2fp6i7hjx9af1wbwr32k217wp2dxmiw-absolute-paths.diff
patching file gettext-runtime/src/gettext.sh.in
Hunk #1 succeeded at 85 with fuzz 1 (offset -1 lines).
applying patch /nix/store/3rhzbwhhjmvcyw4mwk3yrbd127n2c9ml-gettext.git-2336451ed68d91ff4b5ae1acbc1eca30e47a86a9.patch
patching file gettext-tools/src/msgmerge.c
patching file gettext-tools/tests/msgmerge-26
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./gettext-tools/examples/hello-c++-kde/admin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./libtextstyle/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./gettext-tools/examples/hello-c++-kde/admin/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./libtextstyle/build-aux/config.guess
configuring
fixing libtool script ./gettext-tools/examples/hello-c++-kde/admin/ltmain.sh
fixing libtool script ./build-aux/ltmain.sh
fixing libtool script ./libtextstyle/build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf --bindir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/bin --sbindir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/sbin --includedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/include --oldincludedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/include --mandir=/nix/store/v66pgd5rcms77vs3rs5bxx4awx1syrzd-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-man/share/man --infodir=/nix/store/6f00nlm3jr91ixhfwwp035k5dkgg62nf-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-info/share/info --docdir=/nix/store/29cn2jw5miviv9cvzk5lgq49z7mgrh6m-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-doc/share/doc/gettext --libdir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/lib --libexecdir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/libexec --localedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/share/locale --disable-csharp --with-xz gl_cv_func_wcwidth_works=yes --build=x86_64-unknown-linux-gnu --host=armv6l-unknown-linux-gnueabihf
checking for a BSD-compatible install... /nix/store/rsj4pk6h6h8h9w5n8q8p1ng0gpzaxx5c-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for armv6l-unknown-linux-gnueabihf-strip... armv6l-unknown-linux-gnueabihf-strip
checking for a thread-safe mkdir -p... /nix/store/rsj4pk6h6h8h9w5n8q8p1ng0gpzaxx5c-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking build system type... x86_64-unknown-linux-gnu
checking host system type... armv6l-unknown-linux-gnueabihf
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating gnulib-local/Makefile
=== configuring in gettext-runtime (/build/gettext-0.20.1/gettext-runtime)
configure: running /nix/store/5hqig4py7mlk53acr1710cc3b7q1k8m1-bash-4.4-p23/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf'  '--disable-static' '--disable-dependency-tracking' '--bindir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/bin' '--sbindir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/sbin' '--includedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/include' '--oldincludedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/include' '--mandir=/nix/store/v66pgd5rcms77vs3rs5bxx4awx1syrzd-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-man/share/man' '--infodir=/nix/store/6f00nlm3jr91ixhfwwp035k5dkgg62nf-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-info/share/info' '--docdir=/nix/store/29cn2jw5miviv9cvzk5lgq49z7mgrh6m-gettext-0.20.1-armv6l-unknown-linux-gnueabihf-doc/share/doc/gettext' '--libdir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/lib' '--libexecdir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/libexec' '--localedir=/nix/store/pvs3afcmhpkxxdakn06srqr17q0a1sm6-gettext-0.20.1-armv6l-unknown-linux-gnueabihf/share/locale' '--disable-csharp' '--with-xz' 'gl_cv_func_wcwidth_works=yes' '--build=x86_64-unknown-linux-gnu' '--host=armv6l-unknown-linux-gnueabihf' 'build_alias=x86_64-unknown-linux-gnu' 'host_alias=armv6l-unknown-linux-gnueabihf' 'CC=armv6l-unknown-linux-gnueabihf-gcc' 'LDFLAGS=' 'CXX=armv6l-unknown-linux-gnueabihf-g++' --cache-file=/dev/null --srcdir=.
checking for a BSD-compatible install... /nix/store/rsj4pk6h6h8h9w5n8q8p1ng0gpzaxx5c-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for armv6l-unknown-linux-gnueabihf-strip... armv6l-unknown-linux-gnueabihf-strip
checking for a thread-safe mkdir -p... /nix/store/rsj4pk6h6h8h9w5n8q8p1ng0gpzaxx5c-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for armv6l-unknown-linux-gnueabihf-gcc... armv6l-unknown-linux-gnueabihf-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
configure flags: --prefix=/nix/store/l2xsfw55gbxm50h8nhq7q1rxp3zrf026-perl-5.30.1-armv6l-unknown-linux-gnueabihf -Dlibpth=\"\" -Dglibpth=\"\" -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Duseshrplib -Dlocincpth=/nix/store/asnfb4lyg5n6rnvs88xyx73zmfq8lhxz-glibc-2.27-armv6l-unknown-linux-gnueabihf-dev/include -Dloclibpth=/nix/store/qy8b5cfrib8j0xm5h0rjfylc07lnlq48-glibc-2.27-armv6l-unknown-linux-gnueabihf/lib -Dusethreads -Dldflags=\"-lm -lrt\" --build=x86_64-unknown-linux-gnu --host=armv6l-unknown-linux-gnueabihf --target=armv6l-unknown-linux-gnueabihf
ERROR: Unknown argument l
checking for suffix of executables...
checking whether we are cross compiling... yes
builder for '/nix/store/pld0kxp4xi9zqz8zb092927hw096gf6k-perl-5.30.1-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 255
cannot build derivation '/nix/store/2j260fl6f8agdqla4xwpnyf5zsdizkdg-openssl-1.1.1d-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hg2zv60m8j6s15zadmzlfy2lsr1q5rl7-curl-7.67.0-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/623fn8h9cqclwpki7sd2xyrgpk2jpb3m-libarchive-3.4.0-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iwm34xvnydf5r6i7i8q7b01xjyzjycl9-cmake-3.16.2-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iwm34xvnydf5r6i7i8q7b01xjyzjycl9-cmake-3.16.2-armv6l-unknown-linux-gnueabihf.drv' failed
```
Perl build log
```
Setting config_arg0=cnf/configure
Setting config_argc=14
Setting config_args=--prefix=/nix/store/l2xsfw55gbxm50h8nhq7q1rxp3zrf026-perl-5.30.1-armv6l-unknown-linux-gnueabihf -Dlibpth="" -Dglibpth="" -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Duseshrplib -Dlocincpth=/nix/store/asnfb4lyg5n6rnvs88xyx73zmfq8lhxz-glibc-2.27-armv6l-unknown-linux-gnueabihf-dev/include -Dloclibpth=/nix/store/qy8b5cfrib8j0xm5h0rjfylc07lnlq48-glibc-2.27-armv6l-unknown-linux-gnueabihf/lib -Dusethreads -Dldflags="-lm -lrt" --build=x86_64-unknown-linux-gnu --host=armv6l-unknown-linux-gnueabihf --target=armv6l-unknown-linux-gnueabihf
Setting prefix=/nix/store/l2xsfw55gbxm50h8nhq7q1rxp3zrf026-perl-5.30.1-armv6l-unknown-linux-gnueabihf
Setting libpth=""
Setting glibpth=""
Setting installusrbinperl=undef
Setting installstyle=lib/perl5
Setting useshrplib=true
Setting locincpth=/nix/store/asnfb4lyg5n6rnvs88xyx73zmfq8lhxz-glibc-2.27-armv6l-unknown-linux-gnueabihf-dev/include
Setting loclibpth=/nix/store/qy8b5cfrib8j0xm5h0rjfylc07lnlq48-glibc-2.27-armv6l-unknown-linux-gnueabihf/lib
Setting usethreads=define
Setting ldflags="-lm
ERROR: Unknown argument l
```
**Expected behavior**

A succesful build of all dependencies.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.10-hardened, NixOS, 20.03pre209091.100012e55bc (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(rick): `""`
 - channels(root): `"nixos-20.03pre209091.100012e55bc, nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77699

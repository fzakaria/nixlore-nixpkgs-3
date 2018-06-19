From: "Steell" <Steell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openzwave fails to build on unstable
Date: Tue, 19 Jun 2018 01:23:00 +0000
Message-ID: <42197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42197
X-GitHub-Login: Steell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description



### Steps to reproduce
```
$ nix-shell -p openzwave
these derivations will be built:
  /nix/store/gblfi1diqidbqz79cc64g1dpqrm1br56-openzwave-2018-04-04.drv
building '/nix/store/gblfi1diqidbqz79cc64g1dpqrm1br56-openzwave-2018-04-04.drv'...
unpacking sources
unpacking source archive /nix/store/kpmmwrkmnv2qfl2569vm8cq9311zbr9l-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash
which: no git in (/nix/store/0kj52yv9cm3dj3frb98b3a8694gm6lkw-doxygen-1.8.14/bin:/nix/store/v1x85y7wgj69laiz97l2965714i2zz1n-freetype-2.9-dev/bin:/nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin/bin:/nix/store/g0k73mp0f8anb8qyb7pfp876nkg1sr8x-libpng-apng-1.6.34-dev/bin:/nix/store/24fpxqrfryax4nspxmnqww425sx2wff4-fontconfig-2.12.6-bin/bin:/nix/store/n26jmpyiym6k3q7rpkag06g09y57j1ij-graphviz-2.40.1/bin:/nix/store/j50df3ymyqihj6z48pnvbricizp07r1d-libxml2-2.9.8-dev/bin:/nix/store/994hrimm7xn0aj795fn545b5j68ch19y-libxml2-2.9.8-bin/bin:/nix/store/z5wrba182iqmz47w3ihndhbjm8774gsh-pkg-config-0.29.2/bin:/nix/store/q4daccwzqqb8k5wcx45qrbpsl83vbxpc-which-2.21/bin:/nix/store/4rlf2n76k9fphlkqkia61xlqfj62w21h-patchelf-0.9/bin:/nix/store/km4gkvq70cx0axbgpkvr3w80prdf576f-paxctl-0.9/bin:/nix/store/vhg71q6zx8xbb851kyah0flyjjglapq7-gcc-wrapper-7.3.0/bin:/nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/yj9p0rmq6phvg5x653zl9f138pm7cnzg-binutils-wrapper-2.30/bin:/nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/5pi082mkn91pmwrbhfn7hwg52vcppj5s-systemd-238/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/1cy338k5r2xmcbp1x4mg19l1mj0bcx7y-findutils-4.6.0/bin:/nix/store/vmq31b85bvpixxfmc7xf7jl0s1fp7f5g-diffutils-3.6/bin:/nix/store/n5gjyzk0v6n3whwp8fhkfkcbvx47nl2l-gnused-4.5/bin:/nix/store/889crh8aaml1p3fcnq74viqy7sbppz2q-gnugrep-3.1/bin:/nix/store/qh1x4rikr2iqzyrn2adbjr1hyb9a7ihj-gawk-4.2.1/bin:/nix/store/fjh974kzdcab7yp0ibmwwymmgbi6cg59-gnutar-1.30/bin:/nix/store/ix32wkg4z56j44q5rdi5hai0r4biap02-gzip-1.9/bin:/nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin/bin:/nix/store/vw1kl3v5fr1x10na990xj25iafz4dbv1-gnumake-4.2.1/bin:/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin:/nix/store/7jlikb5bpak608f04ydg0p1ahwqicp8c-patch-2.7.6/bin:/nix/store/54a2kafnrsrlhlp6jhd93hsvifchdbd0-xz-5.2.4-bin/bin)
LDFLAGS="" CPPFLAGS="" make -C /tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/ - -j8 -l8 --jobserver-auth=3,4 -- SHELL=/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash
make[1]: warning: -jN forced in submake: disabling jobserver mode.
make[1]: Entering directory '/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build'
which: no git in (/nix/store/0kj52yv9cm3dj3frb98b3a8694gm6lkw-doxygen-1.8.14/bin:/nix/store/v1x85y7wgj69laiz97l2965714i2zz1n-freetype-2.9-dev/bin:/nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin/bin:/nix/store/g0k73mp0f8anb8qyb7pfp876nkg1sr8x-libpng-apng-1.6.34-dev/bin:/nix/store/24fpxqrfryax4nspxmnqww425sx2wff4-fontconfig-2.12.6-bin/bin:/nix/store/n26jmpyiym6k3q7rpkag06g09y57j1ij-graphviz-2.40.1/bin:/nix/store/j50df3ymyqihj6z48pnvbricizp07r1d-libxml2-2.9.8-dev/bin:/nix/store/994hrimm7xn0aj795fn545b5j68ch19y-libxml2-2.9.8-bin/bin:/nix/store/z5wrba182iqmz47w3ihndhbjm8774gsh-pkg-config-0.29.2/bin:/nix/store/q4daccwzqqb8k5wcx45qrbpsl83vbxpc-which-2.21/bin:/nix/store/4rlf2n76k9fphlkqkia61xlqfj62w21h-patchelf-0.9/bin:/nix/store/km4gkvq70cx0axbgpkvr3w80prdf576f-paxctl-0.9/bin:/nix/store/vhg71q6zx8xbb851kyah0flyjjglapq7-gcc-wrapper-7.3.0/bin:/nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/yj9p0rmq6phvg5x653zl9f138pm7cnzg-binutils-wrapper-2.30/bin:/nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/5pi082mkn91pmwrbhfn7hwg52vcppj5s-systemd-238/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/1cy338k5r2xmcbp1x4mg19l1mj0bcx7y-findutils-4.6.0/bin:/nix/store/vmq31b85bvpixxfmc7xf7jl0s1fp7f5g-diffutils-3.6/bin:/nix/store/n5gjyzk0v6n3whwp8fhkfkcbvx47nl2l-gnused-4.5/bin:/nix/store/889crh8aaml1p3fcnq74viqy7sbppz2q-gnugrep-3.1/bin:/nix/store/qh1x4rikr2iqzyrn2adbjr1hyb9a7ihj-gawk-4.2.1/bin:/nix/store/fjh974kzdcab7yp0ibmwwymmgbi6cg59-gnutar-1.30/bin:/nix/store/ix32wkg4z56j44q5rdi5hai0r4biap02-gzip-1.9/bin:/nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin/bin:/nix/store/vw1kl3v5fr1x10na990xj25iafz4dbv1-gnumake-4.2.1/bin:/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin:/nix/store/7jlikb5bpak608f04ydg0p1ahwqicp8c-patch-2.7.6/bin:/nix/store/54a2kafnrsrlhlp6jhd93hsvifchdbd0-xz-5.2.4-bin/bin)
Building OpenZWave Version 
Building tinyxmlparser.o
Building tinyxml.o
Building tinyxmlerror.o
Building tinystr.o
Building hid.o
Building aes_modes.o
Building aestab.o
Building aescrypt.o
cc1plus: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1plus: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1plus: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1plus: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1plus: all warnings being treated as errors
cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:131: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/tinystr.o] Error 1
make[1]: *** Waiting for unfinished jobs....
cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]
cc1: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:142: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/aescrypt.o] Error 1
cc1: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:142: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/aestab.o] Error 1
cc1plus: all warnings being treated as errors
cc1: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:131: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/tinyxmlerror.o] Error 1
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:142: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/aes_modes.o] Error 1
cc1plus: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:131: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/tinyxml.o] Error 1
cc1plus: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:131: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/tinyxmlparser.o] Error 1
cc1: all warnings being treated as errors
make[1]: *** [/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build/support.mk:142: /tmp/nix-build-openzwave-2018-04-04.drv-0/source/.lib/hid.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-openzwave-2018-04-04.drv-0/source/cpp/build'
make: *** [Makefile:20: all] Error 2
builder for '/nix/store/gblfi1diqidbqz79cc64g1dpqrm1br56-openzwave-2018-04-04.drv' failed with exit code 2
error: build of '/nix/store/gblfi1diqidbqz79cc64g1dpqrm1br56-openzwave-2018-04-04.drv' failed
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-22-generic, Pop!_OS, 18.04 LTS`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(steve): `"nixpkgs-18.09pre142651.95a8cb3ade1"`
 - nixpkgs: `/home/steve/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42197

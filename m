From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 libstdc++ on darwin fails to compile
Date: Fri, 15 Nov 2019 00:52:31 +0000
Message-ID: <73319.c554157727@nixpkgs.nixlore.dev>
In-Reply-To: <73319@nixpkgs.nixlore.dev>
References: <73319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73319#issuecomment-554157727
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Several of us on irc are seeing this issue as well, across diverse packages.
> 
> ```
> unpacking source archive /nix/store/s2fbsgci9j4rf1fjz9dvna9fmjj55p04-recode-3.7.6.tar.gz
> source root is xorgproto-2019.1
> setting SOURCE_DATE_EPOCH to timestamp 1561000386 of file xorgproto-2019.1/specs/xproto/Makefile.in
> patching sources
> configuring
> meson flags: --buildtype=plain         --libdir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/lib --libexecdir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/libexec         --bindir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/bin --sbindir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/sbin         --includedir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/include         --mandir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/share/man --infodir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/share/info         --localedir=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/41yzass51vf1hg33q0s75sjlyzsm02p9-xorgproto-2019.1 -Dlegacy=true
> source root is recode-3.7.6
> setting SOURCE_DATE_EPOCH to timestamp 1568377737 of file recode-3.7.6/tests/Recode.c
> patching sources
> configuring
> fixing libtool script ./build-aux/ltmain.sh
> configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/z3ra61zb6c9rfyh1r9hhraj1rf793qd9-recode-3.7.6
> checking for a BSD-compatible install... /nix/store/gnw6yrqy249n62r4q8vy12ispviv3dav-coreutils-8.31/bin/install -c
> checking whether build environment is sane... yes
> checking for a thread-safe mkdir -p... /nix/store/gnw6yrqy249n62r4q8vy12ispviv3dav-coreutils-8.31/bin/mkdir -p
> checking for gawk... gawk
> checking whether make sets $(MAKE)... yes
> checking whether make supports nested variables... yes
> The Meson build system
> Version: 0.51.2
> Source dir: /build/xorgproto-2019.1
> Build dir: /build/xorgproto-2019.1/build
> Build type: native build
> Project name: xorgproto
> Project version: 2019.1
> 
> meson.build:21:0: ERROR: Unknown compiler(s): [['/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc']]
> 
> A full log can be found at /build/xorgproto-2019.1/build/meson-logs/meson-log.txt
> checking build system type... x86_64-pc-linux-gnu
> checking host system type... x86_64-pc-linux-gnu
> checking for style of include used by make... GNU
> checking for gcc... gcc
> builder for '/nix/store/d6i093f12nlbyfnaclh4xwr9lnc395fk-xorgproto-2019.1.drv' failed with exit code 1
> ```
> 
> https://gist.github.com/tbenst/30758ffed0d3c7b1a03515dd6b84e318
> 
> edit: I can confirm that [f5ddd10](https://github.com/NixOS/nixpkgs/commit/f5ddd103e70bdc5eef01ae7bc392b4851610d7da) does not have this issue
> @hlolli maybe change the issue title to reflect that this Unknown compiler issue is broader than just libstdc++ & darwin?

It has been fixed by https://github.com/NixOS/nixpkgs/pull/73423

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 06:01:44 +0000
Message-ID: <44069.c407642889@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407642889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44069&attempt_id=c168d1c8-2235-4801-9701-9522aca84bad)

Attempted: libgcc

The following builds were skipped because they don't evaluate on x86_64-darwin: libstdcxx5

Partial log (click to expand)
```
ln -s /private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/gthr-posix.h gthr-default.h
DEFINES='' HEADERS='/private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/config/i386/darwin-lib.h' \
        /private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/mkheader.sh > tmp-libgcc_tm.h
/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/bash /private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/../move-if-change tmp-libgcc_tm.h libgcc_tm.h
echo timestamp > libgcc_tm.stamp
/nix/store/9r8nrjxq2njgfl879dvd5acm4c8hc79q-clang-wrapper-5.0.2/bin/clang -g -O2 -O2  -DIN_GCC    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -mmacosx-version-min=10.5 -pipe -fno-common -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector   -mmacosx-version-min=10.5 -pipe -fno-common -I. -I. -I../../.././gcc -I/private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc -I/private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/. -I/private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/../gcc -I/private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/../include  -DHAVE_CC_TLS  -o _muldi3.o -MT _muldi3.o -MD -MP -MF _muldi3.dep -DL_muldi3 -c /private/tmp/nix-build-libgcc-7.3.0.drv-0/gcc-7.3.0/libgcc/libgcc2.c -fvisibility=hidden -DHIDE_EXPORTS
clang-5.0: error: unknown argument: '-fbuilding-libgcc'
make: *** [Makefile:491: _muldi3.o] Error 1
builder for '/nix/store/pzy323mkgyigwg7fam3iscxirlxbsnfg-libgcc-7.3.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/pzy323mkgyigwg7fam3iscxirlxbsnfg-libgcc-7.3.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 20:37:57 +0000
Message-ID: <42918.c403140706@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403140706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=f62fd1aa-2a45-475d-9653-f29855cfb4ec)

Attempted: python3.pkgs.cvxopt

Partial log (click to expand)
```
/nix/store/1amqnm1g8088dj1nn349x75pdbwff99h-gfortran-wrapper-7.3.0/bin/gcc -DL2SIZE=33554432 -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/include -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/..//include -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/..//include/contrib -DAdd_ -DF77_INTEGER=int -DStringSunStyle -DATL_OS_OSX -DATL_ARCH_IBMz13 -DATL_SSE3 -DATL_SSE2 -DATL_USE64BITS -m64  -O -fomit-frame-pointer -msse3 -m64 -o xemit_lamch emit_lamch.o -lm
/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/bin/ATLrun.sh /private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/tune/sysinfo xemit_lamch
cp res/atlas_?lamch.h /private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/include/.
make[3]: Leaving directory '/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/tune/sysinfo'
make[2]: Leaving directory '/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/bin'
building of '/nix/store/8738r52can3dwx2crgbzxbd6i2whip9r-atlas-3.10.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/mjmsqf8v1bn0v4c4mdrwvimdpilnk6a6-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9yk0gicww0ixxm6l0f4pfmjkqljlpg7w-openblas-liblapack-join.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/riznj4i48pfa7f102ggx8jcv11iksyib-python3.6-cvxopt-1.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/riznj4i48pfa7f102ggx8jcv11iksyib-python3.6-cvxopt-1.2.0.drv' failed
```

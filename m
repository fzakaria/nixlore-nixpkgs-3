From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Thu, 05 Jul 2018 14:53:39 +0000
Message-ID: <42885.c402749527@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-402749527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=e8e864fd-9c27-421b-86cb-8e9ff459a3a4)

Attempted: gildas

Partial log (click to expand)
```
cp -fr gbl_pi.inc /build/gildas-src-jul18a/integ/x86_64-linux-gfortran-openmp/include/gbl_pi.inc
cpp  -P -traditional -C  -DIEEE="ieee" -DBITS64="bits64" -DLINUX="linux" -DFORTRAN2003_PP -ffreestanding -DGFORTRAN="gfortran" -DGFORTRAN_VERSION="730" -DCFITSIO="yes" -DATM2009="atm2009" -DPNG="yes" -DGAG_USE_GTK -DGAG_USE_OPENMP -DGAG_USE_POSIX -DGAG_USE_PYTHON -DGAG_USE_UNDERSCORE    gbl_nan.incpp | grep -v \#pragma > built/x86_64-linux-gfortran-openmp/gbl_nan.inc
make[2]: *** No rule to make target '/build/gildas-src-jul18a/integ/x86_64-linux-gfortran-openmp/include/gbl_constant.mod', needed by 'integ'.  Stop.
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/gildas-src-jul18a/kernel/include'
make[1]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-jul18a/kernel'
make: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/6jkvwvy9lgllgqfv0ycxd3vw1c548nkm-gildas-20180701_a.drv' failed with exit code 2
error: build of '/nix/store/6jkvwvy9lgllgqfv0ycxd3vw1c548nkm-gildas-20180701_a.drv' failed
```

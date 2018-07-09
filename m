From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Mon, 09 Jul 2018 21:30:34 +0000
Message-ID: <42885.c403626835@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403626835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=e659107c-ba3b-4a90-a1dd-05992b2c0ea1)

Attempted: gildas

Partial log (click to expand)
```

   complex(kind=4), allocatable :: cdata(:,:)

Warning: 'cdata.offset' may be used uninitialized in this function [-Wmaybe-uninitialized]
cpp  -P -traditional -C  -DIEEE="ieee" -DBITS64="bits64" -DLINUX="linux" -DFORTRAN2003_PP -ffreestanding -DGFORTRAN="gfortran" -DGFORTRAN_VERSION="730" -DCFITSIO="yes" -DATM2009="atm2009" -DPNG="yes" -DGAG_USE_GTK -DGAG_USE_OPENMP -DGAG_USE_POSIX -DGAG_USE_PYTHON -DGAG_USE_UNDERSCORE    getcur.f90 | grep -v \#pragma > built/x86_64-linux-gfortran-openmp/getcur.f90
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-linux-gfortran-openmp -I/build/gildas-src-jul18a/integ/x86_64-linux-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-linux-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-linux-gfortran-openmp/getcur.f90 -o built/x86_64-linux-gfortran-openmp/getcur.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
building of '/nix/store/jys3wkwih1pykcpfchhxvhjdzb2kylga-gildas-20180701_a.drv' timed out after 3600 seconds
error: build of '/nix/store/jys3wkwih1pykcpfchhxvhjdzb2kylga-gildas-20180701_a.drv' failed
```

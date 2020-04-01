From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Wed, 01 Apr 2020 20:24:07 +0000
Message-ID: <67032.c607471397@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-607471397
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm dealing with similar issue. In my case I need to make project that is using **stack** as a build tool work on my NixOS machine. I'm not trying to replace stack with nix yet because I know there will be certain complications with this specific project.

I'm using stack's integration of nix. This is the relevant part of the stack.yaml:

```
nix:
  enable: true
  packages: [ zlib.dev
            , zlib.out
            , postgresql
            , gfortran
            , gfortran.cc.lib
            , sundials
            , blas
            , liblapack
            , gsl
            , glpk
            , pkgconfig
            , sundials
            , openblas
            ]
```

The linker error is as following.

```
Linking .stack-work/dist/x86_64-linux-nix/Cabal-2.4.0.1/build/executor/executor ...
/nix/store/llfz611di8wvhszikl3p3wya22ghi57m-liblapack-3.9.0/lib/liblapack.a(dgesvd.f.o):function dgesvd_: error: undefined reference to '_gfortran_concat_string'
/nix/store/llfz611di8wvhszikl3p3wya22ghi57m-liblapack-3.9.0/lib/liblapack.a(dgesvd.f.o):function dgesvd_: error: undefined reference to '_gfortran_concat_string'
/nix/store/llfz611di8wvhszikl3p3wya22ghi57m-liblapack-3.9.0/lib/liblapack.a(dhseqr.f.o):function dhseqr_: error: undefined reference to '_gfortran_concat_string'
/nix/store/llfz611di8wvhszikl3p3wya22ghi57m-liblapack-3.9.0/lib/liblapack.a(dormbr.f.o):function dormbr_: error: undefined reference to '_gfortran_concat_string'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
Completed 199 action(s).
```

This is likely related to [gfortran lapack issue](https://developer.r-project.org/Blog/public/2019/05/15/gfortran-issues-with-lapack/). Any idea how I can resolve this?

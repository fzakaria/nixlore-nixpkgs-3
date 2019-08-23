From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Fri, 23 Aug 2019 09:34:24 +0000
Message-ID: <67032.c524246696@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-524246696
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played around with this a tad more and I was able to get it to successfully build.

Here's the derivation for `lapack`:
```nix
{ mkDerivation, base, blas-ffi, blaze-html, boxes, ChasingBottoms
, comfort-array, data-ref, deepseq, fixed-length, gfortran
, guarded-allocation, hyper, lapack-ffi, lazyio, monoid-transformer
, netlib-ffi, non-empty, openblasCompat, quadmath, QuickCheck
, quickcheck-transformer, random, semigroups, stdenv, text, tfp
, transformers, unique-logic-tf, utility-ht, fetchdarcs
}:
mkDerivation {
  pname = "lapack";
  version = "0.3.1";
  src = fetchdarcs{ url = http://hub.darcs.net/thielema/lapack/; sha256 = "0i24b1mis2czcyklkw08zb1kk72dp7bkicynql8icf19dzwz0mq1"; };
  libraryHaskellDepends = [
    base blas-ffi blaze-html boxes comfort-array deepseq fixed-length
    guarded-allocation hyper lapack-ffi lazyio netlib-ffi non-empty
    semigroups text tfp transformers utility-ht
  ];
  testHaskellDepends = [
    base ChasingBottoms comfort-array data-ref monoid-transformer
    netlib-ffi non-empty QuickCheck quickcheck-transformer random
    semigroups tfp transformers unique-logic-tf utility-ht
  ];
  buildFlags = [
    "--ghc-options=-lgfortran"
  ];
  librarySystemDepends = [ gfortran.cc.lib ];
  testSystemDepends = [ gfortran openblasCompat quadmath ];
  homepage = "http://hub.darcs.net/thielema/lapack/";
  description = "Numerical Linear Algebra using LAPACK";
  license = stdenv.lib.licenses.bsd3;
}
```
You might be able to simplify this as you did above by making changes to the cabal file.

And then the `release.nix`:
```nix
let

  overlay = self: super: {
    haskellPackages = super.haskellPackages.override {
      overrides = hself: hsuper: {
        my-blas-ffi = hself.callPackage ../blas-ffi/default.nix {
        };
        my-lapack   = hself.callPackage ./default.nix {
          blas-ffi = hself.my-blas-ffi;
          quadmath = self.gcc.cc;
        };
      };
    };
  };

  nixpkgs = import <nixpkgs> {
    overlays = [ overlay ];
  };
in

nixpkgs.haskellPackages.my-lapack
```
Building it:
```console
$ nix-build release.nix
these derivations will be built:
  /nix/store/rpvvfy3ln21gwy1dgzqrk2jz2l2flnqd-lapack-0.3.1.drv
building '/nix/store/rpvvfy3ln21gwy1dgzqrk2jz2l2flnqd-lapack-0.3.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/44zyylbbhabj2d62f7lbb6wmjlllcv10-ghc-8.6.5.
unpacking sources
...
/nix/store/qjsmq1bymypxrarc7abkxsq60gvgrwzw-lapack-0.3.1
```

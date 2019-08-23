From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Fri, 23 Aug 2019 09:40:28 +0000
Message-ID: <67032.c524248700@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-524248700
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although like I was saying above, you should always have access to the GCC libraries, so you don't need to explicitly ask for `quadmath`, as long as `-lquadmath` has been passed, since the GCC libraries should always be available:

```nix
{ mkDerivation, base, blas-ffi, blaze-html, boxes, ChasingBottoms
, comfort-array, data-ref, deepseq, fixed-length, gfortran
, guarded-allocation, hyper, lapack-ffi, lazyio, monoid-transformer
, netlib-ffi, non-empty, openblasCompat, QuickCheck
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
    "--ghc-options=-lquadmath"
  ];
  librarySystemDepends = [ gfortran.cc.lib ];
  testSystemDepends = [ gfortran openblasCompat ];
  homepage = "http://hub.darcs.net/thielema/lapack/";
  description = "Numerical Linear Algebra using LAPACK";
  license = stdenv.lib.licenses.bsd3;
}
```

Again, you might be able to change the .cabal file so that this works without needing to mess with nix code at all.

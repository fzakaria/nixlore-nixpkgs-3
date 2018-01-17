From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Cabal Flags Being Ignored?
Date: Wed, 17 Jan 2018 17:49:34 +0000
Message-ID: <33926.c358385951@nixpkgs.nixlore.dev>
In-Reply-To: <33926@nixpkgs.nixlore.dev>
References: <33926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33926#issuecomment-358385951
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ mkDerivation, array, base, binary, openblas, bytestring, deepseq
, random, semigroups, split, stdenv, storable-complex
, vector
, fetchFromGitHub
, darwin
}:
let
  src = fetchFromGitHub {
    owner = "albertoruiz";
    repo = "hmatrix";
    rev = "0d4018b09f1d38bbc05fdc0d8197d0f8a6ce5571";
    sha256 = "0l6pvgkrykjkdi3q71qh7b2fk5alnf9qr9fi80dwj9xyaqpiwn3l";
  };
in
mkDerivation {
  pname = "hmatrix";
  version = "0.18.1.1";
  src = "${src}/packages/base";
  buildDepends = [ (stdenv.lib.optionals stdenv.isDarwin darwin.apple_sdk.frameworks.Accelerate) ];
  configureFlags = [
    "-fdisable-default-paths"
    "-fopenblas"
  ];
  libraryHaskellDepends = [
    array base binary bytestring deepseq random semigroups split
    storable-complex vector
  ];
  librarySystemDepends = [ openblas ];
  # preConfigure = "sed -i hmatrix.cabal -e '/\\/usr\\//D'";
  homepage = "https://github.com/albertoruiz/hmatrix";
  description = "Numeric Linear Algebra";
  license = stdenv.lib.licenses.bsd3;
}

# I have many questions:
#
# 1. I would like to use the blas that comes with OSX but if I replace
# openblas by blas, this derivation(?) picks up the Haskell package
# called blas not the nix package called blas
#
# bash-3.2$ nix-env -qaPf /Users/dom/nixpkgs |
# grep -i blas
#
# blas                                                   blas-3.7.1
#
# bash-3.2$ nix-env -f /Users/dom/nixpkgs -qaP -A haskellPackages |
#           grep -i blas
#
# haskellPackages.blas                                         blas-0.7.6
```

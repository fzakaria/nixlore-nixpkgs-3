From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Z3 package can't find libz3.dylib at run-time on Darwin
Date: Sun, 24 Jul 2016 23:59:14 +0000
Message-ID: <16357.c234811559@nixpkgs.nixlore.dev>
In-Reply-To: <16357@nixpkgs.nixlore.dev>
References: <16357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16357#issuecomment-234811559
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a pull-request with a fix. Temporarily anyone interested can use this snippet to fix it in their config.nix file (in `$HOME/.nixpkg/config.nix`).

``` nix
{
packageOverrides = let
  z3hsk =
    { mkDerivation, base, containers, hspec, mtl, QuickCheck, stdenv, z3}:
    mkDerivation {
      pname = "z3";
      version = "4.1.0";
      sha256 = "1vpmwizxcab1mlz7vp3hp72ddla7805jn0lq60fmkjgmj95ryvq9";
      isLibrary = true;
      isExecutable = true;
      libraryHaskellDepends = [ base containers mtl ];
      librarySystemDepends = [ z3 ];
      testHaskellDepends = [ base hspec QuickCheck ];
      preBuild = ''
        export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:${z3}/lib
      '';
      homepage = "http://bitbucket.org/iago/z3-haskell";
      description = "Bindings for the Z3 Theorem Prover";
      license = stdenv.lib.licenses.bsd3;
    };
in super: let
  self = super.pkgs;
  z3 = self.haskellPackages.callPackage z3hsk { z3 = super.z3; };
in {
  myHaskellEnv = self.haskellPackages.ghcWithPackages
    ( p: with p;
      [ cabal-install 
        z3
      # ...ect
      ]
    );
};
}
```

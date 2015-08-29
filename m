From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Sat, 29 Aug 2015 15:26:08 +0000
Message-ID: <9504.c135999197@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-135999197
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `default.nix`/`shell.nix` that caused `nix-shell` to fail:
```
{ mkDerivation, stdenv
, python, pythonPackages, curl, wsmancli
, base, base-unicode-symbols, bytestring, containers
, directory, GenericPretty, ghc-prim, hashable, interpolatedstring-perl6, MissingH, pretty
, process, shake, tuple, unordered-containers
}:
mkDerivation {
  pname = "foo";
  src = ./.;
  buildDepends = [
    python pythonPackages.paramiko pythonPackages.netifaces curl wsmancli
    base base-unicode-symbols bytestring containers
    directory GenericPretty ghc-prim hashable interpolatedstring-perl6 MissingH pretty
    process shake tuple unordered-containers
  ];
}
```
and..
```
{ nixpkgs ? import <nixpkgs> {}
, compiler ? "ghc7102"
}:
let
  pkgs = nixpkgs.pkgs;
  ghc  = pkgs.haskell.packages.${compiler};
  pkgf = import ./.;
  drv  = ghc.callPackage pkgf {};
  ghci-ng      = nixpkgs.pkgs.haskell.lib.overrideCabal ghc.ghci-ng (oldAttrs: {
    buildDepends = [ ghc.syb ];
    src = pkgs.fetchgit {
      url = https://github.com/chrisdone/ghci-ng.git;
      rev = "738f66f3d1f1a3b7ba574fb9c83da793179a42c3";
      sha256 = "03kz2ysmglgnhcbzw03wrgjsf8pmh87f1ajgvdny3rm2mbg37iig";
    };
  });
  hell-git = pkgs.haskell-ng.lib.overrideCabal pkgs.haskellngPackages.hell (oldAttrs: {
    src = pkgs.fetchgit {
      url = https://github.com/chrisdone/hell.git;
      rev = "442b0fc7cd7e2e9a5b2e43b14540467ddd32d29b";
      sha256 = "0q046zixqz5hd8c2pd4m6gcz3qyl032z8i9xxs0658c36fkk788f";
     };
  });
in with pkgs;
  (pkgs.haskell.lib.addBuildTools drv [
    ghc.cabal-install
    ghci-ng hell-git
    emacs git gitAndTools.git-extras silver-searcher w3m
  ]).env
```

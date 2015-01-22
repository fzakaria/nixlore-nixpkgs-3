From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-ng: hoogleLocal support
Date: Thu, 22 Jan 2015 23:42:13 +0000
Message-ID: <5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5908
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it trivial to get local hoogle info for a given Haskell-NG package set:
``` Nix
let
  ghcPackages = (haskellngPackages.ghcWithPackages (p: with p; [
    ipprint
    hspec
    cabal-install
    cabal2nix
    wai
    yesod
    lens
    hdevtools
    ghc-mod
  ]));

in

runCommand "dummy" {
  buildInputs = [
    ghcPackages
    ghcPackages.hoogleLocal
  ];
  shellHook = ''
    export NIX_GHC="${ghcPackages}/bin/ghc"
    export NIX_GHCPKG="${ghcPackages}/bin/ghc-pkg"
    export NIX_GHC_DOCDIR="${ghcPackages}/share/doc/ghc/html"
    export NIX_GHC_LIBDIR=$( $NIX_GHC --print-libdir )
  '';
} ""
```
How do you feel about this, @peti?

Alternatively, I also realized that I could just put this in my `config.nix`:
``` Nix
  withHoogle = haskellEnv: with haskellngPackages;
    import <nixpkgs/pkgs/development/libraries/haskell/hoogle/local.nix> {
      inherit stdenv hoogle rehoo ghc;
      packages = haskellEnv.paths;
    };
```
Regardless of how we do it (new attribute vs combinator), I'd like to see us have a simple/intuitive way to set-up local hoogle support, especially for newcomers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5908
base-commit: cd28c5517c224c0c969f6bccb1f85dcc280ed7f2

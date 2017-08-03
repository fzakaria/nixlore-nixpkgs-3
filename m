From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod can't find hakyll (ghc-pkg has no problem).
Date: Thu, 03 Aug 2017 04:27:06 +0000
Message-ID: <27893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27893
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

    $ ghc-mod list
    ghc-mod: <command line>: cannot satisfy -package-id hakyll-4.9.7.0-QwF9CFRvSI2XjU031axMw (use -v for more information)

    $ ghc-pkg list | grep hakyll
       hakyll-4.9.7.0

### Steps to reproduce

use following `shell.nix`

    { pkgs ? import <nixpkgs> {} }:

    let
      hs = pkgs.haskellPackages.ghcWithHoogle (self: with self; [
              filepath
              hakyll
              pandoc

              ghc-mod
            ]);
    in
    pkgs.stdenv.mkDerivation {
      name = "haskell-shell";
      buildInputs = with pkgs.haskellPackages; [ hs cabal-install hlint hspec  ];

      shellHook = ''
        export PS1="\[\033[1;32m\][ns-hs:\w]\n$ \[\033[0m\]"
        eval "$(egrep ^export "$(type -p ghc)")"
      '';
    }

## Technical details

* System: `NixOS: 17.09.git.8177561 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `"17.09pre111447.a7c8f5e419"`
* Sandboxing enabled: `build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27893

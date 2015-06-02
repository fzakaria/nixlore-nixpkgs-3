From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 13:02:52 +0000
Message-ID: <8129.c107946834@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-107946834
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the default.nix I am using:
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in rec {
  haskellRethinkDB763 = stdenv.mkDerivation rec {
    name = "haskell-rethinkdb-763";
    buildInputs = [
      pkgs.haskell.packages.ghc763.ghc
      pkgs.haskell.packages.ghc763.cabal-install
      pkgs.haskell.packages.ghc763.cabal2nix
    ];
    NIX_MYENV_NAME = "haskellRethinkDB763";
    shellHook =
      "source ~/.bash_prompt"
    ;
  };
}
```
here is a list of packages that were failing:
```
HUnit-1.2.5.2
ansi-terminal-0.6.2.1
extensible-extentions-0.1.1.4
hostname-1.0
random-1.1
stm-2.4.4
zlib-0.5.4.2
```
Things are still compiling so I will update this list if I hit any others. Thanks!

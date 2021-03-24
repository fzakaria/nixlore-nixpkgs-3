From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide cabal bash autocompletion
Date: Wed, 24 Mar 2021 00:58:17 +0000
Message-ID: <51203.c805390843@nixpkgs.nixlore.dev>
In-Reply-To: <51203@nixpkgs.nixlore.dev>
References: <51203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51203#issuecomment-805390843
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so apparently it's installed but not loaded in the nix-shell.
It worked oince I sourced it `source /nix/store/xm67n82va799vg84kal9n98yxr5nilxr-ghc-8.8.4-with-packages/share/bash-completion/completions/cabal`
from within this shell.nix
```
# from https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.section.md
{
  nixpkgs ? import ./pinned_nixpkgs.nix
  # nixpkgs ? import <nixpkgs> {}
  , compilerName ? "ghc884"
}:

let
  pkgs = nixpkgs.pkgs;

  hsEnv = myHaskellPackages.ghcWithPackages(hs: [
    # hs.cairo
    # hs.diagrams
    hs.haskell-language-server
    myHaskellPackages.cabal-install
    # myHaskellPackages.stylish-haskell
    hs.hasktags
    # myHaskellPackages.hlint
    # haskellPackages.stan  # broken
    pkgs.zlib

  ]);
  # my_pkg = (import ./. { inherit compiler; } );
  myHaskellPackages = pkgs.haskell.packages."${compilerName}";
in
  pkgs.mkShell rec {
    name = "quantum";
    buildInputs = with pkgs; [
      cairo # for chart-cairo
      glib
      hsEnv
      pkg-config
      zlib
    ];

    # see https://discourse.nixos.org/t/shared-libraries-error-with-cabal-repl-in-nix-shell/8921/9
    LD_LIBRARY_PATH = nixpkgs.lib.makeLibraryPath buildInputs;

  shellHook = ''
    # check if it's still needed ?
    export NVIM_LOG_FILE=/tmp/log
    export ASAN_OPTIONS="log_path=./test.log:abort_on_error=1"
    export UBSAN_OPTIONS=print_stacktrace=1
  '';
  }
```

From: "octalsrc" <octalsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: structured-haskell-mode-1.0.20 fails to build
Date: Thu, 06 Aug 2015 19:32:48 +0000
Message-ID: <9092.c128481689@nixpkgs.nixlore.dev>
In-Reply-To: <9092@nixpkgs.nixlore.dev>
References: <9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9092#issuecomment-128481689
X-GitHub-Login: octalsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be fixed by putting a working derivation for `structured-haskell-mode` in `nixpkgs`, or should it somehow be fixed upstream so that the automatic `cabal2nix` derivation works?

I tried using the output of `cabal2nix` to write a working derivation that for it that includes the `haskell-mode` dependency, but `nix-build`ing it still fails with the exact same error (`no such file or directory, haskell-process`).  Am I doing something obviously wrong?
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc7101" }:

let
  structured-haskell-mode = {
    mkDerivation, applicative-quoters, base, descriptive,
    emacs, ghc-prim, haskell-src-exts, stdenv, text

    # Add haskell-mode dependancy to inputs
    , emacs-haskell-mode

  }:

  mkDerivation {
    pname = "structured-haskell-mode";
    version = "1.0.20";
    src = ./.;
    isLibrary = false;
    isExecutable = true;
    buildDepends = [
      applicative-quoters base descriptive ghc-prim
      haskell-src-exts text

      # Not sure whether haskell-mode is needed as a
      # buildDepend or buildTool, so putting it in
      # for both
      emacs-haskell-mode

    ];
    buildTools = [
      emacs

      # Again, putting it in for both
      emacs-haskell-mode

    ];
    postInstall = ''
      emacs -L elisp --batch -f batch-byte-compile "elisp/"*.el
      install -d $out/share/emacs/site-lisp
      install "elisp/"*.el "elisp/"*.elc  $out/share/emacs/site-lisp
    '';
    homepage =
      "https://github.com/chrisdone/structured-haskell-mode";
    description =
      "Structured editing Emacs mode for Haskell";
    license = stdenv.lib.licenses.bsd3;
  };

in
  nixpkgs.pkgs.haskell.packages.${compiler}.callPackage
    structured-haskell-mode
    {
      # Specify where "emacs-haskell-mode" is coming from
      emacs-haskell-mode =
        nixpkgs.emacsPackagesNg.haskell-mode;
    }
```

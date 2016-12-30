From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Fri, 30 Dec 2016 22:29:06 +0000
Message-ID: <21495.c269830072@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269830072
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I guess the problems I'm running into are still stack-intero-related, so I hope you don't mind if I ask here.

I've extended your snippet to use `haskell.callPackage` to establish the haskell package dependencies.

I'm still running into problems -- so the increasingly apparent question is -- should I give up on Nix entirely, and let stack manage state globally for me?

The problems appear during intero boot:
```

 deepfire@andromedae:~/src/tmp$ cat shell.nix
{ nixpkgs  ? import <nixpkgs> {}
, myemacs  ? (nixpkgs.pkgs.emacsPackagesNgGen nixpkgs.pkgs.emacs).emacsWithPackages (epkgs: [ epkgs.melpaPackages.intero ])
, compiler ? "default"
}:

with nixpkgs;

let

  f = { mkDerivation, base, base-unicode-symbols, containers, lens
      , nix, stack
      }:
      mkDerivation {
        pname = "shell-env";
        src = null;
        libraryHaskellDepends = [
          base base-unicode-symbols containers lens
	  nix stack pkgs.git
	  myemacs
        ];
	version = "0.0.0";
	license = "none";
	shellHook = ''
	  export NIX_REMOTE=daemon
        '';
      };

  haskellPackages = if compiler == "default"
                       then pkgs.haskellPackages
                       else pkgs.haskell.packages.${compiler};

  drv = haskellPackages.callPackage f {};

in

  if pkgs.lib.inNixShell then drv.env else drv

deepfire@andromedae:~/src/tmp$ nix-shell --pure

nix-shell:~/src/tmp]$ cat tmp.cabal
name:                tmp
version:             0.0.1
synopsis:            Tmp.
license:             AGPL-3
license-file:        LICENSE
author:              Kosyrev Serge
maintainer:          _deepfire@feelingofgreen.ru
category:            Database
build-type:          Simple
cabal-version:       >=1.10

executable tmp
  main-is:             Utils.hs
  default-language:    Haskell2010
  ghc-options:         -threaded

  build-depends:       base >=4.8
                     , base-unicode-symbols
                     , containers
                     , lens

[nix-shell:~/src/tmp]$ emacs Utils.hs
```
..and then intero boot fails like this:
```

Error: While constructing the build plan, the following exceptions were encountered:

In the dependencies for tmp-0.0.1:
    base-unicode-symbols must match -any, but the stack configuration has no specified version
                         (latest applicable is 0.2.2.4)
    lens must match -any, but the stack configuration has no specified version (latest applicable is 4.15.1)

Recommended action: try adding the following to your extra-deps in /home/deepfire/src/tmp/stack.yaml:
- base-unicode-symbols-0.2.2.4
- lens-4.15.1

You may also want to try the 'stack solver' command

Error: Plan construction failed.

Warning: Build failed, but optimistically launching GHCi anyway
The following GHC options are incompatible with GHCi and have not been passed to it: -threaded
Configuring GHCi with the following packages: tmp
Intero 0.1.20 (GHC 8.0.1)
Type :intro and press enter for an introduction of the standard commands.

<command line>: cannot satisfy -package base-unicode-symbols
    (use -v for more information)

---

This is the buffer where Emacs talks to intero. It's normally hidden,
but a problem occcured.

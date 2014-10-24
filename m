From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package sbv not recognized by ghc and ghci
Date: Fri, 24 Oct 2014 18:28:35 +0000
Message-ID: <4652.c60429359@nixpkgs.nixlore.dev>
In-Reply-To: <4652@nixpkgs.nixlore.dev>
References: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652#issuecomment-60429359
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, nixos-unstable:

```
[shana@lenalee:~/programming/ghc]$ nix-shell -p haskellPackages.ghc -p haskellPackages.sbv --pure
these paths will be fetched (2.94 MiB download, 41.62 MiB unpacked):
  /nix/store/7pzkh93nixyzq6b9ypx57gn4p30w9c5b-haskell-sbv-ghc7.8.3-3.1-shared
fetching path `/nix/store/7pzkh93nixyzq6b9ypx57gn4p30w9c5b-haskell-sbv-ghc7.8.3-3.1-shared'...

*** Downloading ‘http://cache.nixos.org/nar/12jjx1avrwm26lkdvf2ym57y3zdln1h099dx7bwbdh14h51zd0f8.nar.xz’ to ‘/nix/store/7pzkh93nixyzq6b9ypx57gn4p30w9c5b-haskell-sbv-ghc7.8.3-3.1-shared’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3014k  100 3014k    0     0   782k      0  0:00:03  0:00:03 --:--:--  782k


[nix-shell:~/programming/ghc]$ ghci 
GHCi, version 7.8.3: http://www.haskell.org/ghc/  :? for help
Loading package ghc-prim ... linking ... done.
Loading package integer-gmp ... linking ... done.
Loading package base ... linking ... done.
package flags have changed, resetting and loading new packages...
Loading package array-0.5.0.0 ... linking ... done.
Loading package deepseq-1.3.0.2 ... linking ... done.
Loading package bytestring-0.10.4.0 ... linking ... done.
Loading package containers-0.5.5.1 ... linking ... done.
Loading package filepath-1.3.0.2 ... linking ... done.
Loading package old-locale-1.0.0.6 ... linking ... done.
Loading package time-1.4.2 ... linking ... done.
Loading package unix-2.7.0.1 ... linking ... done.
Loading package directory-1.2.1.0 ... linking ... done.
Loading package pretty-1.1.1.1 ... linking ... done.
Loading package process-1.2.0.0 ... linking ... done.
Loading package Cabal-1.18.1.3 ... linking ... done.
Loading package binary-0.7.1.0 ... linking ... done.
Loading package bin-package-db-0.0.0.0 ... linking ... done.
Loading package hoopl-3.10.0.1 ... linking ... done.
Loading package hpc-0.6.0.1 ... linking ... done.
Loading package template-haskell ... linking ... done.
Loading package transformers-0.3.0.0 ... linking ... done.
Loading package ghc-7.8.3 ... linking ... done.
Prelude> import Data.SBV
Prelude Data.SBV> 
Leaving GHCi.
```

I'm betting on clashes with any stuff you might have put in your user profile. For emacs I always use `(setq haskell-program-name "nix-shell --pure --command ghci")`, not using their fancy cabal project thing.

Pass -v to GHC and it should quickly tell you what it looks for and why something is broken.

PS: you don't actually post your `config.nix`.

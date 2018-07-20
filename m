From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Fri, 20 Jul 2018 13:54:16 +0000
Message-ID: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I found a subtle issue with the generic Haskell builder that can make things confusing and the wrong `Cabal` version to be chosen.

Let's say you have an overridden version of the `Cabal` library and (this is an extract from [here](https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix#L164-L168)) a function to use that for a package:

```nix
  useFixedCabal = drv: pkgs.haskell.lib.overrideCabal drv (old: {
    setupHaskellDepends = (if old ? setupHaskellDepends then old.setupHaskellDepends else []) ++ [ Cabal_patched ];
    libraryHaskellDepends = (if old ? libraryHaskellDepends then old.libraryHaskellDepends else []) ++ [ Cabal_patched ];
  });
```

Then you use

```
      hsyslog = useFixedCabal super.hsyslog;
```

You would expect `hsyslog`'s `Setup` file to be linked against the version of Cabal you specified.

However, that is not the case.

It gets linked against the GHC-builtin Cabal in the "global package database".

This is because a dependency of `hsyslog`, `cabal-doctest`, was not built against the custom cabal version. `hsyslog` [uses `cabal-doctest` in its `Setup.hs` file](https://github.com/peti/hsyslog/blob/688b290f7f8551887190cd0d4e451e18b67a41c4/Setup.hs#L12).

(Note in newer versions of `hsyslog` [this is not the case any more](https://github.com/peti/hsyslog/commit/2ef68c45f7b18f9594825ca94f98d4096440a8bb#diff-8288955e209cfbead5b318a8598be9c0) but the issue in general remains for many other packages that have custom `Setup.hs` files.)

The generic builder builds the `Setup` executable from `Setup.hs` by directly invoking `ghc`: https://github.com/NixOS/nixpkgs/blob/e7e5aaa0b938ed53dd96f58c8ebf9e0f7f72e133/pkgs/development/haskell-modules/generic-builder.nix#L330

For my `useFixedCabal super.hsyslog`, this passes a `-package-db=...` that contains the overridden `Cabal`. But GHC will see both the builtin Cabal and the one in the given package DB, see that `cabal-doctest` was built against the non-overridden one, and silently choose the non-overridden one for `hsyslog` too.

There is no warning, see ticket https://ghc.haskell.org/trac/ghc/ticket/15425 which I filed for the GHC side.

What can we do about it?

A workaround is:

```nix
      cabal-doctest = useFixedCabal super.cabal-doctest;
      hsyslog = useFixedCabal super.hsyslog;
```

but for coming up with this this you really need to know the dependencies of all packages so it isn't really feasible.

Ideally, the generic Haskell builder would refuse to build / fail loudly when the Cabal versions passed for packages in dependency chains like `hsyslog` and `cabal-doctest` are not the same.

---

CC @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43849

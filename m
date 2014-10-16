From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal builder and ghcWithPackages can't be mixed
Date: Thu, 16 Oct 2014 21:17:34 +0000
Message-ID: <4560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4560
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we try to do something like `self.cabal.override { ghc = ghcWithPackages (s: [])); }` we will be promptly told that there is no `version` attribute: no wonder, ghcWithPackages is just a buildEnv and it has no attributes that are normally expected from `ghc`

This means that it's not feasible to mix `cabal` and `ghcWithPackages` together in general, which is a big problem: wrapping `GHC_PACKAGE_PATH` and similar is a great pain: most programs wrapped this way will also collect garbage from user's profile. Even if the program exposes flags that are pass-through to GHC, we can't make good use of them because `base` package and friends are not exposed through the calls to GHCGetPackages.

This means that the _only_ way to have a Haskell packages-aware that does not pull in garbage from the user/global package database is for the program to expose a variable/flag which allows us to specify the path to the GHC it should use: perhaps this is why `xmonad` with its `XMONAD_GHC` is the sole user of `ghcWithPackages`.

In fact looking at the `ghcWithPackages` expression, it seems to not pass anything like `-no-global-package-db` or `-clear-package-db` either way so it would seem that it has the same problem as manual wrappers but maybe I'm wrong.

So, is there  a good way to have a Haskell program run with just the specified set of packages, without picking up user/global packages (as if we were using `--pure`)?

Use-cases: Yi text editor, ghc-mod, mueval, basically anything Haskell using wrappers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4560

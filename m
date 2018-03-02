From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Fri, 02 Mar 2018 16:23:42 +0000
Message-ID: <36200.c369971648@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-369971648
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mingw64 is too old for GHC. GHC requires mingw-w64 >= 5

:+1: Definitely you can just bump mingw-w64 straight up. No one before you has seriously worked with that stuff in years.

> cctools asserts `targetPlatform.isDarwin`, which fails.

This should be correct / not affect you targeting windows? Are you working on mac -> windows too?

> ghc binary expressions assert `stdenv.targetPlatform == stdenv.hostPlatform`, which fails during validation.

This is intended. The binary ghcs are not cross compilers.

> The `buildMK` in the ghc expressions is wrong and needs to also include the relevant `$flavour.mk`

Oooo thanks. You obviously know more about this than me, so glad you could be here to catch my mistake :).

> The generic builder uses `hsc2hs` from the `nativeGhc`, but should use `$targetPrefix-hsc2hs`.

:+1: Yeah this was some last-minute hack done be somebody a year ago that was never revisited.

>  `haskellSetupDepends` should come from the `buildPackages` package set as they are compiled and run by the native compiler.

I'd be loath to add more `callPackage`-based splicing, so it would be nice to just have `cabal2nix` get these from `buildHaskellPackages`.

> [ ] `packageOverrides` and `buildPackages` don't play nice together. Injecting a custom `ghc` via `config` doesn't work anymore, as `buildPackages` is fixed prior to the overrides being applied, and `buildPackages` doesn't see any added packages from the `packageOverrides`.

Oh hmm? This is the opposite of the conclusion I came to talking to you on IRC. Did you confirm this after the fact?

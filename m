From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Tue, 06 Mar 2018 01:45:51 +0000
Message-ID: <36200.c370631802@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-370631802
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, I'll hopefully have some clean up ready soon.

> This should be correct / not affect you targeting windows? Are you working on mac -> windows too?

It's not. And yes I do mac -> windows, and hope linux -> windows just falls out as nixpkgs (linux) support is usually much better than nixpkgs (macos).

>> ghc binary expressions assert stdenv.targetPlatform == stdenv.hostPlatform, which fails during validation.
>
> This is intended. The binary ghcs are not cross compilers.

Correct, they are not cross compilers. But they are *used* to build the cross compilers. E.g. I use the 8.2 binary for bootstrapping the cross compiler. And hence I run into that assert.

>> haskellSetupDepends should come from the buildPackages package set as they are compiled and run by the native compiler.
>
> I'd be loath to add more callPackage-based splicing, so it would be nice to just have cabal2nix get these from buildHaskellPackages.

Right. `cabal2nix` will be an additional can of worms. (E.g. configuring the packages for the target properly... -- if I want to build windows, I need `os(windows)` to properly fire. `cabal2nix` tries to compute this statically; but there is some logic for windows and macOS already I believe; we might
need some additional logic for cross compilation though).

>> packageOverrides and buildPackages don't play nice together. Injecting a custom ghc via config doesn't work anymore, as buildPackages is fixed prior to the overrides being applied, and buildPackages doesn't see any added packages from the packageOverrides.
>
> Oh hmm? This is the opposite of the conclusion I came to talking to you on IRC. Did you confirm this after the fact?

I think I did. I believe the core issue is the order in which the `buildPackages` and overrides are applied. At least the approach I've taken in https://github.com/input-output-hk/nix-hs-hello-windows/blob/d790960552792d5daa250594e17371f0fef261e8/config.nix, required to use `customizeGhc` on both the `packages` and the `buildPackages`. Just adding a compiler to the `package.haskell.compiler` set, does not result in that compiler showing up in the `buildPackages.compiler` set.

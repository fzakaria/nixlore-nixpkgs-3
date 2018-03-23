From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Cross Compiling Haskell Packages] Split `Setup` into a separate derivation.
Date: Fri, 23 Mar 2018 09:25:36 +0000
Message-ID: <37691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37691
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building haskell packges, we build the `Setup` binary, and in turn use it to build the package. And alternative would be to use `cabal-install`, which would in turn take care of running `Setup` or run the default for `build-type: Simple`.

This all is moot as long as we don't cross compile, as in that case it doesn't really make much of a difference.

Enter cross compiling: the `Setup` (or `cabal-install`) need to run (and be compiled for) the build machine. While the end product of the derivation is to run on the target of the ghc used.

What we now end up trying to do is, build the `Setup` in the derivation for the target, by swapping out the GHC and instead use the GHC that targets the build machine. As such the derivations environment ends up being some strange mixture of the build and target, and in some cases just falls apart.

To untangle this mess, I would like to propose to extract the building of the `Setup` into a separate derivation. This of course should be fully automated, as we do not want to have to create those for each haskell package.

Let us assume we have haskell package `x`. We split this into `x` and `x-Setup`. Now we build `x-Setup` with the `buildPackages` (this should hopefully; unless I'm mistaken) even automatically solve the issue of `setupBuildDepends` to come from the `buildPackages`.

Building the actual package then will end up just calling the `${buildPackages.x-Setup}/bin/Setup` from `x`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37691

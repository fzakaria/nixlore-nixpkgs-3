From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 03 Sep 2017 23:29:04 +0000
Message-ID: <27319.c326838537@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-326838537
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically, this is a recursive .override on packages which carry the scope information of where it is coming from.

I disagree. This is about functions `args -> val`, and how we manipulate bot the inputs and the outputs of such functions. At a certain level, it has nothing to do with package sets like `haskellPackages`. Without these changes, `makeOverridable` makes the arbitrary choice that we should only be able to manipulate the arguments to the function (by way of `override`), and that outputs should simply not be manipulated. This has served us well for simple derivations, but fails for anything whose output is more meaningful than a derivation. This is evidenced by the fact that `makeOverridable` adds `overrideDerivation`, which is actually an output manipulation that has been blessed with a magic implementation.

This change is about being able to manipulate both the arguments *and* the outputs of these functions; e.g. `overrideDerivation` actually becomes something that anyone could have defined, instead of the magic function it currently is. This happens to apply nicely to package sets like `haskellPackages` because it means we can use `override` to change the package set level inputs like GHC, and `extend` to change the contents of the package set. But the purpose is more general and fairly simple. If I'm understanding correctly, what @nbp is describing is to leave `makeOverridable` the way it is, and to instead have a different mechanism entirely specifically for package sets. Satisfying the full potential of the existing design of `makeOverridable` by removing its restriction to arguments seems much better to me.

---

As for some concrete examples: `haskellPackages` has an `overrides` input, which you can change using `override` to get something similar to `extend`. `reflex-platform` uses this field to define its haskell overrides. The problem is that the package set defined by `reflex-platform` is meant to be a drop in replacement for `haskellPackages`, and `reflex-platform` wants to compose several overrides. So, the fact that someone can't just do `_.override { overrides = ...; }` without undoing and breaking the Reflex overrides fails the goal of being a drop in replacement. The solution is [this unfortunate thing `makeRecursivelyOverridable`](https://github.com/reflex-frp/reflex-platform/blob/1670c5b899658babeda58329d3df6b943cf6aeca/default.nix#L189), which special cases on the `overrides` argument and composes them manually.

I discovered this web of problems when I tried to refactor `reflex-platform` to use the more correct `extend`, and realized that the same problem applies to *any* nix expression you might define with `callPackage`/`makeOverridable`. If I were to refactor to `extend`, it would be a breaking change for any user of `reflex-platform` that then uses `override` on the package set. Another example could be `llvmPackages`. If I wanted to override the `llvm` version used by the other packages defined in that struct, it'd be great if I could do so using `extend`. But as is, there's no way to do this and keep everything consistent with each other short of manually overriding each package and building a new struct out of them. I can imagine a variety of struct-like things, which aren't really package sets but do have more interesting structure than a simple derivation, where compatible `override` and `extend` functions would be useful.

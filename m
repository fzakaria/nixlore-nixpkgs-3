From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Tue, 22 Aug 2017 20:33:47 +0000
Message-ID: <27319.c324143691@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-324143691
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 

>> override and extend should compose
>
> No, there should not be any need for that. If there is such a need, this is a problem related to the way these packages sets are made, and I highly prefer to converge toward a uniform way of writing packages than inventing new way to get around every time.
>
> My take is that this issue is solving the wrong problem. extend are working at the top-level and this should never interfere with override. If you use extend within an attribute of a package set (hackellPackages for example) then you are doing it wrong.

That's _not_ what is meant by "override and extend should compose", and not what this PR is about. Whether one should be able to reference `override` and/or `extend` of a given package set _within_ that same package set is debatable, but again, that's _not_ what this PR is primarily addressing.

> Basically, what I am asking is that the haskell packages to be converted into an overlay which does not make use of extend within a package set. Around, yes, but not inside!

We're not interested in using `extend` of the surrounding package set _within_ the same package set, rather something else entirely.

Consider the following:

(NOTE: I chose the following one-liner for the sake of brevity and concision; a more likely variation would be where you're using an overlay that provides the former half (e.g. because you want a set of known-good Haskell packages suitable for doing GHCJS development with [reflex-frp](https://github.com/reflex-frp/reflex)), and that overlay is provided by someone else in some separate repo, and now in your own project's nix expression, you want to `.override` the overlayed package set such that it uses a different stdenv throughout. To provide a full fledged, real world example like this would require I set up a couple repos and many files and it would generally distract from the real meat of the matter.)

`(haskellPackages.extend my-extension).overide { stdenv = my-stdenv; }`

What should the result be? I would expect a package set with the extensions from `my-extension` _and_ the [original `stdenv` argument](https://github.com/NixOS/nixpkgs/blob/4565378641e668a15ba0d03a6ecec297551c74f9/pkgs/development/haskell-modules/default.nix#L17) to be overridden with `my-stdenv`. Right now in nixpkgs, the best you could get is the _original_, non-extended/non-overlayed `haskellPackages` with `stdenv` set to `my-stdenv`. This applies to all package sets in nixpkgs that provide `extend` and `override` (off the top of my head: erlang packages, kernel packages, haskell packages).

If you flip things around:

`(haskellPackages.overide { stdenv = my-stdenv; }).extend my-extension`

Now you'll have a package set with the extensions, but _without_ the overridden `stdenv`. Again, at the present moment, _all_ package-sets in nixpkgs have this problem.

That's what's meant by "override and extend should compose". If you'll forgive my slight abuse of mathematical notation, this is what we have _right now_ in nixpkgs (where o=override, e=extend, p=package-set):

    e ∘ o ∘ p ≡ e(p(x))
    o ∘ e ∘ p ≡ o(p(x))

If you get a package set from someone else, you'd think it'd be safe to apply subsequent `.override` or `.extend`, but that's _not_ a safe assumption right now, as the package set provided by your overlay (or package function, or whatever sort of intermediate abstraction) will "forget" everything. There's no need for composition here to deviate from the standard mathematical notion:

    f ∘ g ≡ f(g(x))
    ; and thus, for free
    f ∘ g ∘ h ≡ f(g(h(x)))

This PR resolves this problem.

Fundamentally, any solution to this problem will logically _require_ an implementation of `override` and `extend` that are mutually aware of each other. I suspect that's obvious, but I can expound here if needed.

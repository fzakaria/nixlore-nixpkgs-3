From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 09 Aug 2019 00:55:42 +0000
Message-ID: <43795.c519738317@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-519738317
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress:

The second Cabal patch [has just been merged](https://github.com/haskell/cabal/pull/5451#issuecomment-519734180), and cherry-picked on the `3.0` branch.

This means we'll have the two core Cabal patches in GHC 8.8!

> * [ ] The `Cabal` [`--ld-option` GHC passthrough](https://github.com/haskell/cabal/pull/5451) feature is available in nixpkgs
>     * This makes it possible to pass static-linking related linker options (such as linking in `.a` files) only at the linker stage
>     * [ ]  a `Cabal` release is available that includes it
>       * [x]  the [upstream PR](https://github.com/haskell/cabal/pull/5451) has been merged

And the hours of ensuring Cabal is overridden everywhere will go away -- which is the single most time-consuming task/problem in `static-haskell-nix`.

---

> @doronbehar Can you please take this debugging session into a different issue?

Using https://github.com/nh2/static-haskell-nix/issues/40 for it.

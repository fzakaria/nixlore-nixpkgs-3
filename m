From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 20:19:11 +0000
Message-ID: <45727.c417091723@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417091723
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I do not understand the following point at all:

> `allowUnsupportedSystem` should never be used or used to be used.

Why not? In the pull request message, I have listed the use case where this is useful.

> That means if you see something that ought to be build but doesn't, make sure it's marked broken (rather than impossible with meta.platforms). 

How do I know a priori whether a package is "ought to build" on a given platform? Let's have a concrete example: `lkl` in Nixpkgs, or https://github.com/lkl/linux. How am I (or you) going to answer the question of whether the package is ought to build on a) Darwin b) `armv7l-linux` c) `aarch64-linux`?

> If you want to try building something, make sure it's marked broken or working first rather than using allowUnsupportedSystem.

Yes, trying to build something is the exact thing I want to achieve. But before these `meta.available` checks, I could do that without editing a single line of code in Nixpkgs. After them, I no longer can. The task has been made harder due to those checks.

> The libseccomp example is a false example because I believe libseccomp is in fact needed on Linux. If so, just that dependency edge should be modified.

It used to be a required dependency for Nix on Linux, but it was explicitly made optional because RISC-V doesn't support libseccomp: https://github.com/NixOS/nix/commit/690ac7c90b5bf3c599e210c53365c7d229c8b0ff. And I personally agree with that tradeoff. It's far better to have Nix working at all on RISC-V even if insecure in a multiuser context than not supporting Nix on RISC-V at all. But obviously, once RISC-V supports libseccomp, Nix on RISC-V should be switched to use it once it is tested that Nix actually works in that configuration, and that the code to enable the less secure configuration just to support Nix on RISC-V is removed from the nix expression for Nix. And thus, if the code reads:

````
, withLibseccomp ? !stdenv.hostPlatform.isRiscV, libseccomp
````

I can immediately know that the workaround applies to RISC-V, and to only RISC-V. If I were to replace `!stdenv.hostPlatform.isRiscV,` with `true` or just straight away remove the code for `withLibseccomp`,and test my change on RISC-V and know that my change won't break any other platforms. But if it says:

````
, withLibseccomp ? libseccomp.meta.available, libseccomp
````

I cannot know if that workaround can be removed safely (without potentially breaking some other system) or not without digging into the definition of `libseccomp`.

> Also, I am suspicious that @dezgeg, who frequently though not always is against support more systems / combinations of features, is also against the abstractions that make supporting more combinations tractable.

What I want is that Nixpkgs works as consistently as possible even in the rarely used configurations or architectures. Disabling optional stuff to temporarily make things to work should be used as the last resort.

And on a more general level, code is read more often than it is read. When reading code, code which says `withLibseccomp ? !stdenv.hostPlatform.isFoo` tells me immediately what value `withLibseccomp` is going to get in which situations. Code which says `withLibseccomp ? libseccomp.meta.available` forces me to go look into another file for the same answer.

---

With all that said, I got the impression from the people commenting on this (including me) that code of the form `any (x: /* something here */) libseccomp.meta.platforms` (or an equivalent helper function) would be either equivalent or better compared to `libseccomp.meta.available`. Would that work for everyone who commented so far?

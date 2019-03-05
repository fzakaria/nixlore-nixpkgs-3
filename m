From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 10:40:21 +0000
Message-ID: <56227.c469631582@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469631582
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c

>> `.override` might persist in cases where you really want two different versions of the same thing, but in that case `makeOverridable`-like thing should be applied explicitly, IMHO.
>
> Wanting two versions — maybe at once — is a user decision, and if applying `makeOverride` is Nixpkgs decision, we risk having discussions about merits of overriding on specific packages.

Actually, it just struck me that `makeOverridable` can probably be made to work differently altogether. Each package should not store a function to be overriden as it does now, instead it should store a path to its own expression which `callPackage` uses. When a user (or we in nixpkgs, or whatever) calls `.override` on a package for the first time it should just re-import itself. This way packages that don't get overriden will only incur a penalty of a dozen bytes instead of a bunch of complicated thunks.

>>  buildInputs = concatMap (x: x.buildInputs) (args.filter types.flag) ++ (args.filter types.package);
>
> Would cross-compilation concerns make this annoyingly complicated?

Well, true, but, it is already annoyingly complicated. I think that most of `stdenv.mkDerivation` overhead @edolstra talks in his memo comes from dealing with cross-compilation things anyway, so lately I'm thinking that maybe we should just make cross `stdenv` into a separate expression to move all that stuff away from the hot path.

@danbst 

> - module system has two types of checks: check or not to check, but here a new mode is introduced - check only what is known. It would be great to add this as first class support to module system

This is the only use ATM, if something else needs this, let's discuss then, I guess.

> - nixdoc. But nixdoc is tricky - why would we document USE flags, but not document package-specific flags? Perhaps we can do partial documentation for latter - if package funcargs include an option, which is defined somewhere in USE set, then we list "this package is affected by these USE flags: [...]"

Yes, this can be done with `lib.functionArgs`. I agree this should probably be done eventually. But it is out of scope of this patchset.

> - it is very hard to find out all possible config options for all flags, but we know many are common between packages. (Is there any way? `grep` doesn't work here due to genericity of "config" word.) This would be a good place to figure out (and document) all config options, used in `nixpkgs`.

Removing the hackery to make `config` partially checked will break evaluation when using undefined options, which is what you want. So after this gets merged and all of the current `config` options are meticulously documented (there's _a lot_ of them, see my recent PRs) we can just remove the hackery to get `config` into the properly checked state. Then we could start deprecating stuff and so on.

> - we finally need an RFC for non-tested parts of Nixpkgs. ...

I agree that it would be nice have a channel with some use-flags/non-standard configurations tested, but the people running NixOS Hydra can also object with "Eh, you want us to test your stuff for you? Do it yourself."

> - btw speaking of nixos tests: is it even possible to test `pulseaudio` USE flag in nixos test?

`doCheckByDefault` was made for exactly that, if packages' own tests pass then it's usually fine.

> - I'm also :-1: on `extra` attribute. It isn't used in module system, hence it is of suspicious need. After you `evalModules`-ed, you can `builtins.intersectAttrs config.use configEval.use` to get original option definitions. Or am I missing something here? 

And I'm :-0.5: on doing it the way @Infinisil proposes because I feel like those `map`s just copy things around without justification. The advantage of the current version with `.extra` is that it doesn't create multiple memory objects from a single `options.use`.

So I'm thinking that maybe I should just make `.extra` into an implementation detail for `mkUse`.

> - and the minor: the scope override feature can be extracted as patch and merged fast, as it isn't controversial

It might not seem to be controversial in this PR but I have a feeling it will get controversial if it gets its own PR. :)

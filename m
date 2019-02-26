From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 26 Feb 2019 02:12:48 +0000
Message-ID: <56227.c467264579@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-467264579
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abstract: This a critique of https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d. See the code examples at the bottom to get the rough idea of what I want instead.

This thing is long and different parts of it are carefully interlinked (I spent years thinking about it and last two hours typing this out), so, please, if you want to comment on this, first read @edolstra's thing, carefully, think what it implies, then read _all_ of this, carefully. Thanks in advance.

@edolstra

Firstly, if anything, this is the reverse of adding more ad-hocness. It uses what we already have (NixOS module system) to add structure to what urgently needs it for years (`config`).

Secondly, https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d draws a picture of a very different Nix and Nixpkgs. If your argument against this is "let's wait for 'configurations' to land in Nix" then, I guess, we should also stop adding new modules to NixOS too while we are waiting, they are "ad hoc" too, are they not?

Thirdly, I'm very skeptical about the approach https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d outlines in general. When I saw your talk at NixCon, honestly, I didn't like it, I felt that Nix's design was KISS, but "configurations" were not. Since then I got my feelings sorted out and rationalized, so let me describe what is the problem with "configurations", IMHO.

All the problems you outline in the document

> The Nix package manager, Nixpkgs and NixOS currently have several problems:

are about typing and introspection, "configurations" mixes them up in a very peculiar way and adds some more mechanics on top.

Sure, typing needs a type system, there's a bunch of very solid research on those. Introspection usually needs reflection, AFAIK there's not that much solid research on that, but there are good examples, and in dynamically typed interpreted languages like Nix things are generally fairly simple, assuming we don't go too deep into dynamic type generation combined with type inference (aka "staging") or something. Your experiments in "configurations" don't look very interesting to me because programming language theory (PLT) has standard approaches to solving all the problems you outline. (Disclaimer: yes, I'm biased, I do PLT research professionally, just google/ddgle/etc my name.)

That is not to say "damn you for exploring 'configurations'", but current Nix is very KISS in PLT-sense, I like things (especially PLT things) adhering to the KISS-principle, I subscribed to that kind of Nix, and your "configurations" steer off, way off, that course.

Nix and Nixpkgs with "configurations" are very different Nix and Nixpkgs.

So, let me talk about problems you note in detail (I guess I should have written that there as a comment to that gist, but it is related here, and I'm lazy, so I'll write it here instead and maybe link there later)

> * Poor discoverability of package options. Package functions have
>   function arguments like `enableFoo`, but there is no way for the Nix
>   UI to discover them, let alone to provide programmatic ways to
>   change them. Likewise, there is a global configuration mechanism
>   (`config.*`) but the Nix UI doesn't know about it.

To the second point of `config`, this PR solves it, using current infra. We can even expose all of this via something like `nixos-option` to get a UI, exactly like NixOS does, if desired. In any case, whatever NixOS has or will have, this PR can.

To the first point of package options, I agree. This is a typing problem (i.e. you want package arguments to have types so that flags would be separable from packages). #56110 shows one possible solution within current Nixpkgs infra. (An ugly and requiring massive changes, but a working one. But the ugliness can be reduced to almost zero by splitting `callWithScope` from `callPackage`, as noted there. Though, explicit typing would be a much better solution, IMHO, see below.) The UI problem for that is a problem of introspection into function arguments. But Nix has enough of introspection for this already: assuming #50643 gets applied (I have a cleaner version, btw, but it does not matter for the general argument) we can simply map `package-list.nix` with `functionArgs` to get whatever UI we want.

> * Ad-hoc override/configuration mechanisms in Nixpkgs: `.override`.,
>   `overrideDerivation`, `super: self:`, overlays, `config.*`.

I agree. `.override`s should not exist. IMHO, packages should require their dependencies to have compile-time options they need, these requirements should then be merged like if they were NixOS modules, `pkgs` should then be tied into a knot over the result of those combined requirements to produce "overrides" to all the packages all at once.

I.e. in NixOS terms: packages should be NixOS modules, packages that depend on other packages should just set their configuration options as they see fit, everything then would be "overriden" exactly once. (SLNOS slowly drives in this direction.)

Overlays as a scope-modification mechanism are okay, maybe, I think.

`.override` might persist in cases where you really want two different versions of the same thing, but in that case `makeOverridable`-like thing should be applied explicitly, IMHO.

> * Very inefficient evaluation mechanism. To get metadata about a
>   package, `nix-env` needs to evaluate a derivation, just to be able
>   to extract its `name` attribute and other metadata. Quite apart from
>   being inefficient, it's not guaranteed that evaluation succeeds
>   (e.g. a package might have an `assert stdenv.isLinux`, so on macOS
>   you can't even *see* the package).

The second `assert`y part can be solved by #36229 using any of the solutions discussed within. It just needs work. The first `name` point, if it is even valid for the current state of Nixpkgs (I'm not sure, after https://github.com/NixOS/nixpkgs/commit/ae16dd1a15dfbe29c6a1de61c4cc23e2cd6487f0 I would think not), simply means that Nix's `derivation` is not lazy enough, let's make it more lazy then, I guess. `stdenv.mkDerivation` part was already long solved by #33057.

>   Also, derivations and package function need to hang on to their
>   inputs to make `.override` and `.overrideDerivation` work. This
>   makes it impossible to garbage-collect inputs.

Yes, `.override` needs to (mostly) die, as discussed above.

> * The functional style of package definitions is verbose and of
>   questionable value. That is, package functions need to specify
>   dependencies in three places: 1) at the use site, e.g. `buildInputs
>   = [ libfoo ]`; 2) as a function argument, e.g. `{ libfoo }: ...`;
>   and 3) at the call site, e.g. `import package.nix { inherit libfoo;
>   }`. The last one can be elided using `callPackage` but that's an
>   ugly hack.

I agree, in SLNOS we have several iterations of `mkUFDerivation` described in https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370180008 (but don't read it, read the code below instead).

I'm not quite happy with it, I do think it would be nice to have some Nix language support for this, but I'm pretty sure that solving this problem does not require "configurations", it just needs types with some attachable introspection data, see below.

> * The NixOS module system is implemented as a library function, which
>   causes oddities like the need for a `mkIf` function (due to a lack
>   of laziness in the language when merging attribute sets). Evaluation
>   is also pretty expensive.

Personally, I'm not particularly concerned about this ATM (I think this problem will solve itself eventually with enough typing), but I know there are alternative module systems that are built on top of current Nix. E.g. @Ekleog's https://github.com/NixtOS/nixtos (https://github.com/NixtOS/nixtos/blob/master/tests/example.nix). (And I'm not sure whether @7c6f434c's things count as a module system.) While SLNOS kinda drives in the opposite direction of making NixOS modules into packages with monoidal services and stuff.

> * Inconsistent configuration styles between NixOS (the module system)
>   and Nixpkgs (function arguments, and an ad hoc `config` attribute
>   set).

Yes, I agree, packages should be modules, modules should be packages. See below.

> * `nix-env` has no notion of package plugins. For example, there is no
>   way to install `flashplayer` into the `firefox` package. Nix doesn't
>   know that `firefox` is a wrapper script generator that takes a list
>   of plugins and that `flashplayer` is something that can be plugged
>   into that list. Nixpkgs has numerous other examples of such
>   "composable" packages, e.g. TeX (`texlive.combine`) and GHC
>   (`ghcWithPackages`).
>
>   Such compositions can be expressed in Nix expressions
>   (e.g. `ghcWithPackages (pkgs: [pkgs.mtl])`), but how to do so is not
>   discoverable except by searching the Internet or grepping the
>   Nixpkgs sources.

I would suggest starting by attaching introspectable `haskell` scope to `ghcWithPackages` and similarly for other examples. I would think that should solve it, but I have not thought about it long enough to make any general claims.

# Conclusion

In short, I think that your "configurations" proposal correctly captures the main problems: Nix needs types and a way to attach introspection data to said types. But the rest of "merge" mechanics "configurations" imply I'm not a fan of (if you think that merging is too slow then let's distill it out of NixOS and make a nix builtin for it).

I think, instead, attrsets need to have optional types and packages should be made to look something like this:

```hypothetical-typed-nix
{ types  # : attrset by type inference
, stdenv # : attrset by type inference

, gtk2 : types.package # can be derived by type-inference, written for clarity
, gtk : types.package ? gtk2

# this can be typed as "bool" by type-inference
# but we override to add type introspection data
, gtkSupport : types.flag {
    # normally, documentation for common flags should be done via `config.use` this PR introduces
    # but if it is something package-specific, then this
    description /* : types.str by definition */ = "Build with GTK support";

    buildInputs /* : types.listOf types.package by definition */ = [ gtk ];
  } ? false

# maybe there it should be something like this even
, qtSupport : types.use.qt ? false
# which would add the default version of qt to buildInputs by default
# and document everything nicely there
, ...
}@args: stdenv.mkDerivation {
  # this can just be the default, assuming `mkDerivation` gets args as argument too
  buildInputs = concatMap (x: x.buildInputs) (args.filter types.flag) ++ (args.filter types.package);
}
```

while "NixOS" services should look like this

```hypothetical-typed-nix
{ types, services
, tor : types.package
, ...
}@args: services.mkService {
  # again, this should be the default
  path = concatMap (x: x.buildInputs) (args.filter types.package);

  # etc etc
  execStart = "...";
}
```

Going this way requires much less intrusion into Nix and Nixpkgs compared to "configurations". The first version can simply allow attaching optional type information (i.e. no type inference, type inference in a staged system is manageable, but non trivial) to attrsets, that will immediately solve like 80% of the problems you note: `lib.functionArgs` will become `lib.functionTypesAndDefaults`, and it can then by used to generate all the documentation and all the UIs you want uniformly. (This is the direction I'm planning to push SLNOS into.)

In any case, I think merging this PR and using its infra to cleanup `config`, even if for a couple of releases, would be helpful to whatever way prevails in mainline Nixpkgs eventually.

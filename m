From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 03:05:40 +0000
Message-ID: <36229.c370198204@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370198204
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have already implemented and committed multiple solutions to remove duplication between `buildInputs` and the function parameters, and all of them were

I'm not aware of anything except `composableDerivation` and things similar to how `cmus` expression is done. Any pointers?

> I think there is some idea about too many combinations making things untestable or the exact use pattern of library versions hard to establish or risk of having different default dependency versions for downstream packages and problems when combining them further downstream. 

I can get behind that argument. But I also see a solution: simply hide non-default versions by default with something like `knownVulnerabilities`, e.g. `knownBetterVersions` :)
You need it? And it doesn't meet the default nixpkgs inclusion conditions? You just have to enable it explicitly.

> The thing that happens with 3–5 years and limited implementation is not based as much on NIH, as on accumulation of support for some feature that makes reverting a small enough implementation unattractive.

That is another plausible explanation, yes, but seeing how NixOS slowly adopts things that were proposed and wholeheartedly rejected years ago I wonder if that is actually the case.

My experience shows that most people hate reading others' source code. In SLNOS we have "show you did your research first" rule (which, you might have noticed, I try to follow in my nixpkgs PRs too). Anything non-trivial has to provide relevant references like "it's a remake of/solution to such and such nixpkgs/Triton/GuixSD/Gentoo/Arch/Debian/etc PR/issue/etc".

> and just passing `null` leads to shorter default-case expressions anyway (and that is what too many people care about).

Eh? My whole point that it is not. Did you read the above?

> As for `null`s not allowing to check something — why exactly? I can check for `null` just fine.

By

> it can also properly check any deps between flags (which `.override` fails to do and `null`s forbid you to even think about, btw)

I mean that flags are strictly more expressive than `null`s. How do you properly disable `x11Support`? You set it to `false`. How you do that with `null`s? You override all the X11 libraries with `null`s? Seriously? Flag dependencies are easy to check, ad-hoc `null` overrides are much harder to check properly (expressions get large and ugly pretty fast).

But if one almost never overrides things because hydra cache then, yes, all of that is purely academic.

> Platforms from deps is iffy,

But completely optional and independent from the rest of the above (it's just that I like the idea). Because I like all the ideas that lead to more automation. Computers are cheap. My time is very limited. I hate cross-compiling shit for hours at a time to find out that what I actually needed is not actually supported.

> unifying deps and arguments meets pushback,

"Yes, but why?"

> and the rest actually requires human input.

If you mean "the expressions need to be rewritten" then, yes, they do.

> So when you find out that people want the most limited packages possible, there is just nothing to generate.

=/

> It is probably better to make as much of the distinctions inside Nixpkgs as possible library functions, and not these splits into the lists like `nativeBuildInputs`.

It just came to me that you can do that with the SLNOS `mkUFDerivation` too, like so

```
mkUFDerivation (x: {
  native = mkNativeBuildInputs [ "pkgconfig" ];
}) body
```

and a proper `stdenv.mkDerivation` (or whatever else) wrapper in the wrapper.

> The most expensive part of Nixpkgs is the leaf package expressions, and if one could just give them a different `stdenv.mkDerivation`, the package version/patch database could be maintained together by everyone and the stdenvs could be different.

Hm. That is quite an interesting idea, actually. But I don't see that working for complicated packages with intricate interplay between inputs and build phases, but most packages can be written this way, yes.

I don't see that happening in nixpkgs, though. Such a thing is just too far away from what the core of contributors cares about.

> In the context of `meta.broken`, that probably means putting everything into `meta.broken`; maybe with optional-trace-generating wrappers around groups of conditions to hint whether the failure is likely to be a buildtime or a runtime one.

Eh? But why? It isn't like `nix-env` depends specifically on `meta.broken` or something. We can do pretty much whatever with `meta` attributes. Why not do something fuzzable then?

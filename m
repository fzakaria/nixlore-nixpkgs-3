From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 10:43:38 +0000
Message-ID: <36229.c370218978@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370218978
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I have already implemented and committed multiple solutions to remove duplication between `buildInputs` and the function parameters, and all of them were
>I'm not aware of anything except `composableDerivation` and things similar to how `cmus` expression is done. Any pointers?

Well, for example `helperArgNames` (up to beginning 2016)

>You need it? And it doesn't meet the default nixpkgs inclusion conditions? You just have to enable it explicitly.

I wonder is a bot could maintain `nixpkgs-attic` repository, which would automatically make the version-addressed snapshots of Nixpkgs `master`. If some version is not present in `master` anymore, it just stops getting any changes. A policy could be that the versions that are still present in Nixpkgs should be changed there (this would be ‘‘enforced’’ by the bot actually overwriting the changes), and for old versions anything goes if someone cares.

>That is another plausible explanation, yes, but seeing how NixOS slowly adopts things that were proposed and wholeheartedly rejected years ago I wonder if that is actually the case.

I have seen the full spectrum of reactions to changes from committers pushed to master — reverts, negotiating the scale down, complaints with no action. Basically, there is a desire for minimalism, but then there are practical considerations that slowly erode the will to oppose the feature creep. 

>> and just passing `null` leads to shorter default-case expressions anyway (and that is what too many people care about).
>Eh? My whole point that it is not. Did you read the above?

Yes. Passing the null often allows the expression that doesn't care. Your list of supported overrides is in itself longer than many expressions I have written.

>How do you properly disable `x11Support`? You set it to `false`. How you do that with `null`s?

Just `libX11`. Yes, flags are more expressive, but they are more explicit, and have to be paid some attention during package updates, and that last part means they will not gain support in the next three years.

>But if one almost never overrides things because hydra cache then, yes, all of that is purely academic.

Most high-volume Nixpkgs committers don't use a complex set of overrides (either because Hydra or because they want a set of expressions that receives the most community testing), so your arguments for USE flag — valid arguments — are arguing for an undesirable tradeoff. 

>> unifying deps and arguments meets pushback,
>"Yes, but why?"

Maybe evaluation times, actually. Or evaluation RAM footprint. Maybe also the distant hope of having static typechecking for Nix one day.

>> and the rest actually requires human input.
>If you mean "the expressions need to be rewritten" then, yes, they do.

No, I mean that of the 8 remaining lines, you can generate zero with Nix. You cannot set maintainer, you do need human input for platforms, you cannot calculate the license in pure Nix.

>Hm. That is quite an interesting idea, actually. But I don't see that working for complicated packages with intricate interplay between inputs and build phases, but most packages can be written this way, yes.

Maintaining the interplay between flags and build phases is something that a lot of people in Nixpkgs want to avoid. So this will have to live in a separate repo.

We-ell, if you can beat LibreOffice into submission without going mad, I can Just Commit It and I know from experience that people just take whatever LibreOffice version someone else updates. As long as it resembles a working LibreOffice version. And I also will gratefully accept work from someone else for LibreOffice updates.

In general if the expression is hard enough to get right even for one set of options, I would expect supporting more build variants to be even harder.

>I don't see that happening in nixpkgs, though. Such a thing is just too far away from what the core of contributors cares about.

Nixpkgs packages have pressure to minimalism. We just need to steer it into a direction that is slightly more convenient to parse from outside. I mean, most Nixpkgs expressions are already there — if you pass them fake `stdenv`, you get _all_ the valuable information there is (inputs, version, patches) with little effort.

>> In the context of `meta.broken`, that probably means putting everything into `meta.broken`; maybe with optional-trace-generating wrappers around groups of conditions to hint whether the failure is likely to be a buildtime or a runtime one.
>Eh? But why? It isn't like `nix-env` depends specifically on `meta.broken` or something. We can do pretty much whatever with `meta` attributes. Why not do something fuzzable then?

I have been in a discussion whether some attributes in `meta` should _not_ ever exist. A wrapper function which is just a trace-if-desired could be simpler to negotiate into Nixpkgs mainline, and easy to override in the downstream use-case.

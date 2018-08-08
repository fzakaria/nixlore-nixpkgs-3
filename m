From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Wed, 08 Aug 2018 02:38:50 +0000
Message-ID: <44601.c411264969@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-411264969
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me preemptively remind you that I mean no personal offense. I see the argument, I disagree with the argument, I dump by thoughts about the argument. Such things are much easier to do via another anonymous peer review system, but NixOS uses GitHub which insists on contributors having names with all the attached personality-related anthropological baggage.

Let me also remind you that the service layer implementation of the module system is one of the three main disagreements between the current NixOS and SLNOS (with the other two being use flags and systemd), so I'm obviously biased.

@nbp

> For all the uses cases mentioned here, a simpler alternative is to add an overlay ...

By that same logic, instead of providing `boot.kernelPackages` option we should make users override `pkgs.linuxPackages` with overlays. Such a design reverses the normal relation where nixpkgs provides and NixOS modules use. What I hear you saying is that you want to introduce NixOS-module-specific overlays to nixpkgs for every module that manages an overridable lists of packages. That's way worse than `functionTo`, see below.

> Another option, is to create an attribute set which contains the packages to be used as argument

So, instead of

```nix
whateverPackages = p: with p; [ a b c ];
```

users would have to write

```nix
whateverPackagesSet = pkgs.whateverPackagesSet_version;
whateverPackages = with config.whateverPackagesSet; [ a b c ];
```

Isn't that just an ugly encoding of the same function to monoid by tying-the-knot over `config.whateverPackageSet` with a module system itself?

Yes, it is. And your previous solution does the same by tying-the-knot over `pkgs` argument of the module system with overlays.

I also feel like this encoding even apparently looks more complicated than the original. You had several tiiiiny local functions that produced lists, but to hide the fact that they are functions you now have to encode their arguments with huuuuuge fixed points over the whole module system (or via overlays over the `pkgs` argument of the module system) and set/override some seemingly unrelated things.

Also note that neither solution works for multi-instance services (which NixOS doesn't implement ATM, I know, but see below), in both cases you won't be able to give names to your overlays/system.build-like options beforehand.

> ... but until I see these alternative fail ...

Define "fail". These alternatives fail modularity and KISS-principle checks: they encode the same monoids, but with worse encodings.

To paraphrase Ben Franklin: "Those who would give up Sane Semantics to purchase a little Apparent Simplicity, will have neither good Semantics nor actual Simplicity."

> ... if we have to explain category theory to understand NixOS ...

1) Neither functions nor monoids are "Category theory".

2) To "understand" NixOS module system one would need to understand both of them anyway (one might reason in an equivalent system, but if one understands how module system works one most certainly understands both already).

3) "Understand" != "Use", to use `functionTo` you don't need to understand what it does. Most users won't even be aware that it exists, even when using the options in question, as witnessed by the current state of having said options without anyone complaining (unless they try to assign them from several places and the module system which has no types for them starts to panic).

> I think that functions are a documentation hell to explain to someone who has only manipulated `apt-get install` commands so far

That's not an argument.

1) You don't need to explain, just give examples, newbies copy-paste and modify ready-made examples.

2) Also note that you can't plainly explain how your solutions work either, the user has to set/override some seemingly unrelated things (overlays, some random variables) for them to work properly.

"Hey, so why do I have to use `config.` before `whateverPackageSet` in the assignment to `whateverPackages` to make it work?"

"Because that is not an assignment and `config.` is a dark secret art of the module system you'll never understand before you understand functions, fixed points, and mkMerge attrset monoid anyway. So, please go learn some functional programming first."

Btw, this reminds me that you criticized monoidal services design with a similar "grand-mother" argument (https://nixos.org/nix-dev/2014-December/015370.html). Do you, like, hate monoids or something?

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 14:13:39 +0000
Message-ID: <36229.c370232315@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370232315
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, for example `helperArgNames` (up to beginning 2016)

Hm. From what I can surmise from `git log -S helperArgNames` and #4210 the issue with `builderDefsPackage` was that it was more copy-pastey than plain `mkDerivation`s for packages with small number of flags (which is the most packages of nixpkgs), that is. See e.g. cc9547dcf99f63e1046b25b9273bbc4b3999b341 or 8878e8ec05845b92fc5bca7f22c5bb0a0f19dad4. This is not the case with `mkUFDerivation`.

Any more examples? I seriously want to know why every other attempt failed. Please teach me what to search with. I looked at `git log --numstat pkgs/build-support/ | grep -E '^\s*0\s*[1-9][0-9]*' | sed 's/^[^p]*//' | sort | uniq` but there's nothing else (except already mentioned `builder-defs`) that looks like it might be the thing I want.

ATM I see no drawbacks to `mkUFDerivation` except marginally longer evaluation times.

> I wonder is a bot could maintain `nixpkgs-attic` repository

If nix could partially evaluate and dump code as data (Guix has this for free because they do it in LISP, btw) `mkUFDerivation` would cost nothing and attic bot could be implemented pretty easily by just partially evaluating, dumping, and then deduplicating expressions from `all-packages.nix` on every master commit.

> Yes. Passing the null often allows the expression that doesn't care. Your list of supported overrides is in itself longer than many expressions I have written.

In which case you could just dump all of it into `required` and get exactly the same lack of extensibility.

> so your arguments for USE flag — valid arguments — are arguing for an undesirable tradeoff. 

But I also argue that adding fuzzing on top of `mkUFDerivation` changes that tradeoff. Well, whatever. I see your point, you see my point.

> Maybe also the distant hope of having static typechecking for Nix one day.

A-ha-ha. (It would be cool, indeed, but knowing how nixpkgs does things now: "a-ha-ha".) I do want to write an alternative interpreter (with incremental and partial evaluation) for nix in Haskell or Rust eventually, though.

> you do need human input for platforms, you cannot calculate the license in pure Nix

Well, actually... You know about my fascination with autogenerating platforms already. But you could do that for licenses too. I actually did implement a license checker for `checkMeta` that checked that you didn't link (with `buildInputs`) against GPL packages in non-GPL packages. And got a ton, A TON, of evaluation errors :) The reality is that nobody actually cares about the licenses. If you start properly checking them nothing ever evaluates. But the moral of that story is that if people did actually care about the licenses, you could derive them from package deps too. Just sayin'.

> We-ell, if you can beat LibreOffice into submission without going mad, I can Just Commit It and I know from experience that people just take whatever LibreOffice version someone else updates. As long as it resembles a working LibreOffice version. And I also will gratefully accept work from someone else for LibreOffice updates.

:) No thanks. But I'll ask in SLNOS. But the positive result is unlikely. :)

> In general if the expression is hard enough to get right even for one set of options, I would expect supporting more build variants to be even harder.

I think fuzzing changes that.

>>I don't see that happening in nixpkgs, though. Such a thing is just too far away from what the core of contributors cares about.
>
> Nixpkgs packages have pressure to minimalism. We just need to steer it into a direction that is slightly more convenient to parse from outside. I mean, most Nixpkgs expressions are already there — if you pass them fake `stdenv`, you get _all_ the valuable information there is (inputs, version, patches) with little effort.

... but no information about the options. Since options are the hardest part of an expression, it seems easier to me to maintain a parallel set of expressions that "borrow" src, patches and meta from master's expressions and do the rest themselves.

> I have been in a discussion whether some attributes in `meta` should _not_ ever exist. A wrapper function which is just a trace-if-desired could be simpler to negotiate into Nixpkgs mainline, and easy to override in the downstream use-case.

I agree. Fuzzing, though.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Mon, 25 Feb 2019 00:04:53 +0000
Message-ID: <56227.c466832569@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466832569
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthewbauer
>
> More importantly, note that the big advantage of this `extraScope` technique over overrides and hence overlays is that `extraScope` comes before attribute defaults in package expression (as applied by `callPackage`), which means that if you have
>
> ```nix
> { stdenv
> , someOption ? value
> , otherOption ? someOption }: ...
> ```
>
> then overriding `someOption` via `extraScope` will also override `otherOption`, while overriding via `.override` will not because `makeOverridable` will already have fixed the old value inside.

Actually, it looks I remembered that wrong

```nix
test1 = callPackage ({ firstOption ? true, secondOption ? firstOption }: { inherit firstOption secondOption; }) {};
test2 = test1.override { firstOption = "one"; };
test3 = test2.override { firstOption = "two"; };
```

$ nix-instantiate --eval -A test3.secondOption # "two"

does the right thing (since the beginning of `makeOverridable` in git log history, AFAIKS). Now I wonder why this got into my "common sense", maybe I remembered it wrong because I actually wanted the reverse:

```nix
test4 = test1.override rec { firstOption = "one"; secondOption = firstOption + "X"; };
test5 = test4.override { firstOption = "two"; };
```

$ nix-instantiate --eval -A test5.secondOption # "oneX", but, semantically, "twoX"

which is indeed easy to do via `nixpkgs.config.common` referencing itself. I have no idea now.

So, I retract the above statement, and its use as a basis for the

> then follow changes to nixpkgs to monitor changes to dependencies between said opinions and fix my overrides on updates

argument.

That argument itself is still valid, however, as for instance in the headless overlay example I would still need to monitor nixpkgs for changes to the packages I use in case something new starts depending on xlibs, with `extraScope` that's completely automatic.

In any case, "the amount of work needed to maintain a consistent set of overrides" is the main argument for `extraScope` and use-flags anyway, IMHO.

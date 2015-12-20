From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Sun, 20 Dec 2015 23:43:33 +0000
Message-ID: <11503.c166165509@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166165509
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think moving old emacsPackages to Ng should be done first. I'll start
doing some of that this week (most notably, I plan to merge two
`org-mode` expressions into one that has `*Support` options so that one
could use `gnuplot` and `diaa` out of the box).

> Controversial suggestion: old expressions that do not have a
> maintainer should just be removed in favor of the up-to-date
> expressions. Thoughts?

Pretty much all expressions don't have any.

Surely, removing derivations that produce byte-by-byte equal binaries
from `emacs-packages.nix` can be done without any drawbacks.

As for removing expressions updated in MELPA, I'd say it's okay, but it
should be done with one removal per commit so that stuff can be
reverted. Preferably, removals should be done by people that use those
packages to minimize reverts. E.g. I use `org-mode` like there's no
tomorrow and know how it supposed to work in 95% of its functions, so
I'm pretty sure I can work with those expressions, but, e.g. for `helm`
I use ~2% of it's functionality, so I'm unlikely to notice if something
breaks.

I'll look into packages added by me this week.

> The next step is to go through and remove the old expressions. If the
> old expressions made modifications to the packages (patches, etc.),
> then the generated expressions will need to be overridden.

Btw, it would be nice to have a canonical example here on how one is to
do that. I suppose it should be something like

```
package = melpaPackages.package.override { melpaBuild = d: d // {... stuff ... }; };
```

or

```
package = melpaBuild {
  inherit (melpaPackages.package) pname src;
  ...
  stuff
  ...
};
```

but maybe not.

Finally, I noticed that

1) attributes in JSON files are sorted in peculiar ways, not
lexicographically. Is that by design?

2) there're no descriptions and licenses there, which is not that good.
Can we do something about that?

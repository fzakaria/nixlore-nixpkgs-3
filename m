From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 07 Jan 2018 18:55:31 +0000
Message-ID: <33057.c355843714@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355843714
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I missing something?

Yes. I propose the following experiment: try to explain to yourself why #22277 works as expected (it does) for `${pkg.out}/bin/binary --arg` use case without reading the rest of this comment.










(Really, try it.)













#### The answer

#22277 moves `check-meta` to `.name` access. What we actually need there is a check on `.outPath` (like this PR does explicitly).
But #22277 archives that check implicitly. How? Beware! Sacred knowledge! `nix` evaluates `.name` when evaluating `.outPath`.

#### My thoughts

I think #22277 is a hack. This PR treats the check on `.name` as it should - a hack that is ought to be reverted after `nix` is fixed.
Also evaluating checks directly on `.outPath` is slightly faster (but this PR slows down `meta` a bit, so I'm not sure about the end score).

This PR, as you've noticed, also adds other stuff like `.meta.name` and `.meta.evaluates` (with `config.checkMetaRecursively`), which is a requirement (with current IMO buggy nix behavior) and a very useful thing respectively for #32424.

This PR also moves a bunch of code and changes indent, which is common thing in my PRs (I like things being tidy), but it seems this fact historically prevents merging of my PRs that touch the core nixpkgs :( My OCD is really unhappy about this.

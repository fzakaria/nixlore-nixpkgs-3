From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 07 Jan 2018 21:53:18 +0000
Message-ID: <33057.c355855806@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355855806
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not really unexpected that `derivation` primitive evaluates `name`

Correct. But I reason like this: its not unexpected that `p1 * p2 == x` for two primes `p1`, `p2` and some number `x`, but that question in reverse is half of RSA.

> In my eyes the performance could be rather significant

Why?

This PR: `pkg.outPath -> (extendDerivation check derivationArg).outPath -> {new attrset}.outPath -> eval check-meta`
Your PR: `pkg.outPath -> (addPassthru derivationArg check).outPath -> {new attrset}.outPath -> nix asks for .name -> eval check-meta`

Not much of a difference (in theory).

> OK.  I'll try to find time to review this PR in detail, including the performance impact and relation to my WIP on that.

OK.

> I suppose it will be best to have a let-binding that is used twice &ndash; once without the assertion and once with it.

I decided against it because

> From a brief look, I think `.meta.name` will be missing the suffix added by cross-compilation &ndash; I guess that's not intentional?

that is intentional. Consider `configuration.nix(5)` manual cross-generated on a branch with related packages PR applied. I don't see why would anyone want cross-compilation junk in the names of all (literally, every single one) related packages there.

The more I think about it, the more I accept the fact that `.meta.name` is not actually a hack (unlike an `assert` in `.name` is), but a good thing.
For example, what if package has a name like "the spaces are intentional" or some funny Unicode chars in it? You can't put that into /nix/store, but with this PR you can set `meta = { name = ...; }` in the derivation and it will override the displayed name as it should (and maybe `nix-env` should be patched to display `.meta.name`, not sure yet).

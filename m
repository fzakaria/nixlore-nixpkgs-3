From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 00:21:26 +0000
Message-ID: <27427.c317293040@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317293040
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not against reverting---it would be more work for me but I have
> already caused more work and pain than than that from the reversion
> for many other people.

Why? I reverted it locally without any conflicts and no problems since.

> But I do think the line-based way is ultimately better, which I think
> everyone agrees.

I don't. Why not go all the way to `IFS="\0"` then? Paths can have
newlines in them too. Since neither space nor newline can be used in
shebangs I don't see any difference between those two for building
executable packages with nix. And if I wanted to use `nix-store` as a
generic storage interface or something I would go for '\0'.

> Insofar that the patches move us one step closer to that, and do not
> interfere with a revert, I see no issues with merging them once I can
> test them.

I don't understand what you are talking about. I don't see any
substantial followups in master ATM. All I ask is to revert
3cb745d5a69018829ac15f7d5a508135f6bda123 because of the

> pain

From my point of view it looked like this: an old revision worked
perfectly, master failed, hundreds commits in between. "Okay, then."
Debug the package in question until "aha, it doesn't propagate packages
anymore" discovery (minutes), check history for anything obvious (~half
an hour), nothing, "Okay, then.", write a simple script that checks that
the package propagates its deps into `result` (minutes), bisect nixpkgs
with that script, wait awhile (days), as there was a mass rebuild on
almost every step, revert the culprit, "Aaaaah, finally.", argue that
the source of that misery needs to be reverted in master so that other
people won't need to repeat that (hours).

> Also, keep in mind for users that *can* update Nix manually, doing so
> is a more immediate solution than waiting for the channels to catch up
> to the revert.

Except.

* How do I know that this new silent "behavior" is supposed to be
  fixed by updating nix?

* What if I use nix provided by my distro and have no idea how to build
  it myself?

* Is it normal that `nix-env -i <package>` for nix before those two PRs
  for nix and the same `nix-env -i <package>` after produce completely
  different environments on the same revision of nixpkgs?

* (Because produced environments don't depend on nix version. Should
  packages depend on nix version they are build with?)

* How do I know that I should not only update my nix, but also to rebuild
  all my user environments to get the fix?

My point is: if you want to keep
3cb745d5a69018829ac15f7d5a508135f6bda123 in master and have everything
work as it should (without any craziness itemized above) you should
update `lib/minver.nix` in nixpkgs to require a future nix version.
This, of course, will break evaluation for everyone until that future
version comes out. Which strongly suggests that
3cb745d5a69018829ac15f7d5a508135f6bda123 needs to be reverted for
everyone now.

I've already spent my time bisecting the problem and reverted its source
(and will keep reverting any followups until `lib/minver.nix` gets
updated, because we don't just break things in SLNOS). But you are free
to do whatever, of course.

In any case, you have to consider that there are some poor nixpkgs users
struggling with the side effects of that change right now. And some of
them would feel those effects for quite awhile after everything gets
"fixed" because nix with 3cb745d5a69018829ac15f7d5a508135f6bda123
propagates at least some of the problems directly into /nix/store and
you'll have to --gc and rebuild those environments to fix that. (Which,
by the way, is another reason to use buildEnv from nixpkgs in nix
instead of the builtin buildenv, but I digress.)

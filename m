From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Require 2FA for all committers
Date: Tue, 03 Jul 2018 22:27:13 +0000
Message-ID: <42761.c402309901@nixpkgs.nixlore.dev>
In-Reply-To: <42761@nixpkgs.nixlore.dev>
References: <42761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42761#issuecomment-402309901
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Many words (TL;DR is below)

>>Macs have "memory chips of unknown purpose" on their motherboards too, btw.
>
> Well, are there any CPUs above 1 GHz that don't list a kind of non-user-controllable CPU-in-CPU in their official specs?

Sandy Bridges without Intel ME blobs do 2+GHz. But without user-modification, sadly, there are none, yep.

That's a different issue, however. "State about you that you can't control" is not the "computation you can't control". The former is worse, as the latter can be simply fed with false data.

> There is a bit of extra security — passively keylogging the GitHub VM doesn't yield enough data for long-term compromise, and token creation causes an email notification.

I don't think _long-term source code compromise_ is likely in a FLOSS project anyway. Too many eyes. I regularly audit changes to projects I use heavily before updating (including nixpkgs; pretty easy to do, btw, just mark your revision with `git branch -b last-review` and then `git fetch ; git log --reverse --format="%H" last-review..nixpkgs/master | xargs -n1 -I{} git show {}`, record revs of all the untrivial changes, and then review them extensively, rinse and repeat). I understand that most people don't do this, but even the small number is enough. (Having a distributed web-of-trust system for this where you could sign-off already commited patches, preferably with a confidence level (like "LGTM", "careful LGTM", "careful LGTM, 1 level of recursion into deps careful LGTM", "security audit", etc), would be nice, though.)

Meanwhile, there's just no way around two+-person sign-off if you want to defend against a sneaky version of the source level attack (change something very subtle security-related, potentially with no actual compromise of member credentials necessary, as somebody could merge it without noticing).

But if I were the red team I wouldn't go for the git repo anyway, I would go for the Hydra cache as it provides much wider immediate impact while having much less visibility.

> there is no way to verify if the latter has [not] occured…

This argument applies to Hydra as much as to user credentials. How do you know that members's passwords/2FAs are reasonably secure? You can't. How do I know that Hydra cache is reasonably secure? I can't. Which is the reason why I don't use Hydra cache at all.

As to

> The point is to have at least some second factor.

and

> And as I said: a messed-up 2FA setup is probably still less vulnerable to bulk attacks than silly password reuse, and there is no way to verify if the latter has occured…

I see that point, but I think it is a security theater that is bound to fail spectacularly against determined attackers, as outlined above. For-all-to-see source code level compromise is embarrassing, but it is of low impact even if that change gets into and compromises Hydra. After all, you get the whole source code of the attack.

# What I would

What really needs defending is the path to the binary cache that doesn't involve the sources. That is to say, I would require all the core and most of the leaf packages to be reproducible and build everything on at least two separate infrastructures. which, btw, you already have, now all you need is to make GrahamcOfBorg to verify Hydra cache (via Tor, btw, or else Hydra could lie only to OfBorg) and vice versa.

As to the source level, as I mentioned on multiple occasions before, I would start by splitting nixpkgs into two repositories with a single tree: "package updates only", "everything else". This separation is easy to enforce by matching paths of changed files and it will make things significantly easier to discover (interesting things go into "everything else") and review ("package update only? only changes the minor version and the hash? still builds? LGTM!", which is trivial to check by automatically comparing drvs with OfBorg).

Then, the "packages updates only" part could be automated almost completely by feeding the output of @r-ryantm to @GrahamcOfBorg and verifying that stream of diffs with a simple script run by independent parties.

All other changes (including the merges of batches of diffs from "packages updates only" repo into master) should get multiple sign-offs.

# TL;DR

In short, now that I know that I can play along with this security theater with `oathToolkit` and `zbar`, I'm :+0: over this issue.

I do think that 2FA is the least of our security-related problems, though.

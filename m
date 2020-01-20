From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Mon, 20 Jan 2020 21:45:45 +0000
Message-ID: <77985.c576439300@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576439300
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not trying to derail this thread, but people make this argument all the time and I literally do not understand it. Does the problem somehow become untenable because you have to look at the logs first? This argument pre-supposes that interested parties are somehow motivated enough to un-break complex packages -- which might require serious work -- but are also too lazy to run `git revert` first. Are you suggesting that running `git log` and `git revert` before doing the actual _hard part_, which is un-breaking them, is somehow a show stopper?

It seems what you are saying here is that `meta.broken` is redundant
and all intelligent people should be studying git history and using
the `git revert`. I have no problem with that. In my mind the issue
here is a political one. This has to do with how peer reviewing
works. When you delete an expression the burden of proving that it
should be removed is on you. If I submit a PR which unbreaks an
expression, then accepting it is, usually, a matter of building on
ofborg and merging.  When I need to "reintroduce" a previously removed
expression, you might be reviewing it and asking me what the hell am I
bringing and telling me that it was all already decided in #77985.
From the positions of the formal logic my two revert PR's are
equivalent, but in reality the outcomes may be not.

> Aside from that, even if packages are broken, they still have to evaluate, which means that any kind of refactoring has to take them into account. This means they have continuous maintenance overhead for as long as they're in the tree. They still use resources even if Hydra doesn't evaluate it.

This is also why we delete broken expressions if they are not fixed
after some time. Also, I'm not so convinced that very much testing is
given to refactoring of the broken packages in real practice.

> Not every project immediately deletes broken code, and I'm not suggesting we delete packages the second they break. But this is a specious argument in general, I think.

This is why we are having this discussion.

> (I actually think the _attractiveness_ of Nix, and how it makes these problems so much more tractable, is part of the reason people don't want to delete things. In other distros, it would be more clearcut because so many things we pull off are so hard. It's very tempting to keep things around "because it's just so easy". But those things still aren't free, either.)

Yes, Nix is amazing, it allows to easily tackle some problems that are
usually tricky. This is, however, was not one of my arguments for
keeping gcc 4.9.

> 
> I am also 100% uninterested in what compilers RHEL are shipping or what Ubuntu Trusty is shipping, frankly. The argument they're still supported is also not true: they literally are not supported by upstream GCC developers (in fact, only 8.x and 9.x are, and for good reason: it's difficult to maintain multiple years of release branches, backport relevant fixes, and generally do the work). They are only "maintained" insofar as the developers of distros that have stable releases using them may share patches or whatever for them if stuff breaks, but that's not quite the same thing.
> 
> But I don't see why the maintainers of categorically different distributions with _vastly_ different designs (and _funding_!) should dictate our decisions, in this case. RHEL 7 also ships a 3.10.x franken-kernel that has millions of lines of code backported from the 4.x series, up to like kernel 4.5, at the expense of hundreds (thousands) of engineer hours. Our release branches live for 8 months, tops. They have _completely_ different users and priorities than we do, it's simply not relevant or useful to contrast with them, IMO.

I am not a maintainer of any of those distros, and I am in no position
to dictate some decisions. I'm just claiming that there are reasonable
use cases for these expressions. As far as I know, there is no
officially declared goal for NixOS to "support latest versions only"
or "be more like ArchLinux rather than Ubuntu".

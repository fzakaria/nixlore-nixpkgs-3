From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Tue, 07 Mar 2017 10:41:10 +0000
Message-ID: <23441.c284685668@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284685668
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Franz Pletz <notifications@github.com> writes:

> You are not alone. Even project members can have a hard time getting in useful changes. This is one of the biggest problems we're currently facing and we need a solution soon or we won't be able to scale our development efforts. More people would maintain forks instead of contributing new code. We need a useful and well-defined contribution process but first we need to solve other governance issues in the project,. For instance, we're not able to reach a decision on controversial issues other than "nobody has reverted that commit" or try to invoke our BDFL. This the big think I'd like to tackle in person with project members at the next Nixcon.

Good, then let me pour my frustrations here. Feel free to cite,
copy-paste or reuse in any other way anything I wrote here, into other
nixpkgs issues and nix-dev list for that discussion.

IMO one of the worst problems with nixpkgs process is that new hot stuff
gets merged (think systemd, hardening), while reworked for nix tested by
time borrowings from other distros don't.

I know people who now maintain their own forks (we exchange patches
privately from time to time, "nix underground movement", lol) after
hardening got merged in (because of #18995 and/or slowdowns, not
everyone has new shiny Ryzens and Kabby Lakes (or even wants them,
because of Intem ME and AMD PSP)), others switched from NixOS way back
after switch for systemd (and I'm tempted too, every second systemd
update breaks something new. Like recently why why!? did they break
`utmp`? Just why? Now a lot of old useful UNIX stuff doesn't work on
NixOS. Fuck systemd! I'm like super tempted to switch to Gentoo with nix
on top because of that shit, or fork that part of nixpkgs too.).

My fork was started after the original #6968, which did what #12877
discusses the possible implementation of.

The fun fact is: original #6968 can solve #18995 with something like
`nixpkgs.config.stdenv.disableHardining = [ "all" ];` or
`nixpkgs.config.gcc_wrapper.disableHardining = [ "all" ];` in
`configuration.nix`. But `nixpkgs.config` is deprecated and
`packageOverrides` is the way to go, right?

> Regarding your fork, I can take a look at your work and can the very least merge in stuff that I know about. Do you have it on Github?

Nah, it's very personal, because I patch a lot of software to my
preference my branch is a mess.

After #6968 I stopped using overrides. Everything I can do with my
`nixpkgs.config` on steroids I do using it. Everything else I "override"
directly in my nixpkgs fork. This way git produces a merge every time
something potentially breaking the override gets commited to `master`.
Which is way better than debugging `packageOverrides`.

But back to the topic. I'm not sure there's a way to solve controversial
issues like that without actually forking. You can't have
`nixpkgs.config` to be optional, its either ignored and broken/not
useful at all as in `master`, or it informs every package expression in
nixpkgs, as in my fork.

Same with hardening. You either have it on by default, slowdown everyone
and produce #18995, or you don't and you loose some potential benefits
on security breach. Potential because "control flow bending" gets around
hardening, so IMO it's pretty useless, compiling everything with
`-fsanitize=address` would've been more useful, but it's not trivial to
implement and it'll blow the size of binaries, and so that needs a
proper expert discussion (and I don't think I'm enough of an expert for
that, btw).

Or you implement useful `nixpkgs.config` like #6968 did and make
everything configurable. (Note, that `packageOverrides` are not an
option for that, because you don't want to override every single package
by hand.)

But that's a serious policy decision too, because just having a fork
that does that is not useful. You need to actually compile most of the
packages with and without hardening to prevent bitrot and to provide
binary caches.

In my case, I'm just too busy and too lazy to comb my fork and make it
something public can enjoy. But even if I waste some time and do the
combing, what number of people will use it?

I don't think most people have a couple of 8-cores with 32G of RAM
laying around just to compile nixpkgs for themselves. And if you have
less than 12G of RAM then compiling nixpkgs spills into swap (and takes
a week per mass rebuild) or turns into a maintenance job of fixing
compile-time options of every package to reduce RAM requirements. Even
16G is not enough to deterministically compile all of nixpkgs, e.g.
firefox and libreoffice, or libreoffice and Agda start compiling
together and you get OOM.

Also note that our BDFL @edolstra is either on opposite side on every
issue mentioned here, or does not care. Which is kinda depressing.

Also, since GitHub is not a mailing list this issue and discussion will
get forgotten as soon it will get closed. And most people are too lazy
to care for a new issue with "read discussion from #suchandsuch, but
continue that discussion here". (Sometimes I feel like new technology is
conspiring against the older more sane approaches, using network effects
to push better stuff of the market. I can think of a handful of
instances more from the top of my head.)

> Back to the topic of this PR: I think your changes are generally useful and using qemu from nixpkgs is the right choice, if it works. Most xen vulnerabilities seem to be in fact vulnerabilities in qemu, which we would fix anyway.

My thoughts exactly.

> So from a security standpoint, I would welcome removing the vanilla version or let xen default to xen-light if it doesn't cause any immediate problems for users of the vanilla version (you mentioned some issues but I'm not sure how serious). As 17.03 is already branched off and will be released soon, this could be done for 17.09. Still half a year to go. :smile:

Yep, it has some technical problems, though. Like I have no idea why
`xen-light` needs `seabios` and `ipxe` (which should be external too,
but `xen`'s configure doesn't give such an option ATM).

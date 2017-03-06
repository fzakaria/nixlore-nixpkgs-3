From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Mon, 06 Mar 2017 21:04:01 +0000
Message-ID: <23441.c284531668@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284531668
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First some cc's to people who've updated xen stuff in the past: @ts468 @domenkozar 

Disclaimer: I'm not a xen user, so not going to merge this. Sorry.

> Firstly, I had a fair share of rather meh experiences in pushing changes to nixpkgs when people rejected them for years and then reimplemented them themselves (with toposorting of `fileSystems` people picked up my rejected branch #11484, which was nice, but most of the time things simply get reimplemented, e.g. I'm netbooting NixOS for >3 years now, and my original rejected proposals got reimplemented in netboot
installer ~30% ATM), most of the time reimplementations are rather 1:1 with my old changes. This is rather demotivating.

You are not alone. Even project members can have a hard time getting in useful changes. This is one of the biggest problems we're currently facing and we need a solution soon or we won't be able to scale our development efforts. More people would maintain forks instead of contributing new code. We need a useful and well-defined contribution process but first we need to solve other governance issues in the project,. For instance, we're not able to reach a decision on controversial issues other than "nobody has reverted that commit" or try to invoke our BDFL. This the big think I'd like to tackle in person with project members at the next Nixcon.

Regarding your fork, I can take a look at your work and can the very least merge in stuff that I know about. Do you have it on Github?

> In short: I'm trying not to break things by doing a minimal change to the current top-level `xen` derivation.

Back to the topic of this PR: I think your changes are generally useful and using qemu from nixpkgs is the right choice, if it works. Most xen vulnerabilities seem to be in fact vulnerabilities in qemu, which we would fix anyway.

So from a security standpoint, I would welcome removing the vanilla version or let xen default to xen-light if it doesn't cause any immediate problems for users of the vanilla version (you mentioned some issues but I'm not sure how serious). As 17.03 is already branched off and will be released soon, this could be done for 17.09. Still half a year to go. :smile: 

I agree with @grahamc that we should take care not to needlessly increase the complexity of the expression, but in this case it does seem useful to me.

So :+1: from me to go ahead with this and the other changes you proposed like fixing the xen-dom0 module. Unfortunately, I can't help you much with testing. Thanks for your work!

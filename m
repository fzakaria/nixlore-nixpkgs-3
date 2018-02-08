From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 12:12:42 +0000
Message-ID: <34724.c364093744@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364093744
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case mostly because it would allow me to fix the autoreconf incompatibility.

How does that incompatibility affect sage? I'm not sure if I understand the problem.

> It might be hard to maintain sage with system packages without package pinning but having the possibility to plug some in manually to fix this kind of bug would be nice.

I agree, that would be nice.

> Also because right now a nix-build will compile everything from scratch, that's crazy.  The alternative of patching sage even more doesn't look sexy.

Yes, thats annoying. But then again, the sage developers themselves strongly advise against using all system packages: https://wiki.sagemath.org/faq#Wouldn.27t_it_be_way_better_if_Sage_did_not_ship_as_a_gigantic_bundle.3F-1
I think really the best would be to continue using sages package declarations, but build them using nix (through some kind of automatic package generation, as mentioned in that comment).
I probably won't implement that though. If you're interested to do that, I'd be glad to help.

For what its worth, sage should soon be in the binary cache. At the moment its not because of an issue with the nixUnstable hydra uses, which will be fixed as soon as staging is merged into master. See the last few comments of #34387.

> When looking at this doc, one can specify ver yfew out of tree packages apparently (grep for SAGE_MP_LIBRARY) http://doc.sagemath.org/html/en/installation/source.html#make-targets

As far as I know, Debian manages to build sage with only system dependencies. If you're interested, thats probably where to look.
Archlinux too, but I'm not sure to which degree they use system dependencies.

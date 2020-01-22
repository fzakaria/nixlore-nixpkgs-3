From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Wed, 22 Jan 2020 22:15:45 +0000
Message-ID: <77985.c577411659@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-577411659
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also be fine with dropping FoundationDB 5.x builds, too, since they're pretty heavy to build and I imagine most people are running 6.x at this point.

:+1: 

> I'm not sure why do you call this a burden, the patch would need to be applied only once.

Tbh this was more of an assumption: the compiler isn't maintained by upstream anymore and I'm afraid that if we try to keep the package alive, we'll have to invest way too much resources into this. I'm fine with using patches for CVEs or to properly integrate a package into the Nix ecosystem, but I'm not sure how much effort this will be which is why I raised concerns.

> The only "reasonable use case" you brought up is that other distros use them

Admittedly there's one more use-case: mobile-nixos. @samueldr mentioned earlier that he's actually interested in getting more dependencies tracked by `nixpkgs` and removing `gcc49` would be a step backwards.

But please keep in mind that I don't have a really strong opinion about this, I mainly started this to push the glibc update forward. I'll re-add a fixed gcc49 for now, but as most of you seem to have push access, it's fine for me if that part isn't merged :)

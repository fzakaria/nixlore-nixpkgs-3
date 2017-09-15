From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: various changes
Date: Fri, 15 Sep 2017 22:34:29 +0000
Message-ID: <29440.c329919304@nixpkgs.nixlore.dev>
In-Reply-To: <29440@nixpkgs.nixlore.dev>
References: <29440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29440#issuecomment-329919304
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that initially it was only meant as a sandbox for testing
> potentially controversial features, so I'm kind of meh on adding more
> hardned variants apart from `latest`, but if somebody wants it then
> I'm not against it.

I didn't notice any slowdowns after booting into it and `dmesg` now
clearly shows that I have some security problems, which has a nice
motivating effect :)

TBH, I think we shouldn't just enable most (except `PANIC_*` and
`DEBUG_*`) of those options by default. Users that need to run legacy
software can use an "insecure" kernel.

> Would you mind if I cherry-picked only the commits affecting hardened-config?

Nah, feel free to pick whatever you like. But the last commit (xen)
depends on the first, so they are not exactly independent.

Also, the first commit, IMHO, needs to be merged to 17.09 too. I was
really surprised `features` didn't actually do anything (they have no
effect on `master`, `_xen_dom0` kernel has the same hash as the
default).

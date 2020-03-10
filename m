From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 10 Mar 2020 22:46:05 +0000
Message-ID: <79975.c597357140@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-597357140
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're now done with all of the update PRs!  Every package has either been upgraded on `master`, or has an open PR fixing/upgrading/removing it.

As of this writing, there are 12 open PRs left. The last couple Rust upgrades got really grindy as I encountered a handful of broken packages that have been abandoned upstream without commits for years; in these cases I sent PRs deleting the packages entirely.  In most other cases, we can fix the broken builds on master by just upgrading (as in, they had been broken for a long time, not related to this issue).

I think it probably makes sense to backport the new cargo fetcher implementation to 20.03 now. The main motivation in doing so would be to make it easier to backport Rust updates to 20.03, since right now a maintainer has to re-run the build to re-compute the `cargoSha256` after cherry-picking the commit from master to 20.03.  What do you think @ma27 @marsam @NixOS/backports ?

Note that this isn't a forced option; we can keep the old fetcher on 20.03 if we want to, it's just inconvenient for maintainers cherry-picking backport commits if we do so.

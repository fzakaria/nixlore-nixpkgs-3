From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Sun, 27 Dec 2026 18:39:10 +0000
Message-ID: <531657.c8127629427@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8127629427
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps regarding 26.11, we could somehow expose it exclusively for use within nixpkgs, in order to not advertise it as a stable attribute? Not sure how we would do that though :/

@Scrumplex I don't see why we wouldn't want out-of-tree usages. We can wait e.g., a month, before backporting to see if any issues come up. This lines up with the timeline for `fetchCargoVendor` in 2024 that I was remembering:
- https://github.com/NixOS/nixpkgs/pull/349360 (Nov 16th)
- https://github.com/NixOS/nixpkgs/pull/362288 (Dec 6th)

But we're getting ahead of ourselves, let's get this ready for unstable first, and then we worry about backporting.

> My only worry is that some niche use cases don't work with this. But perhaps this is still good to merge into master to evaluate it in production? We can always drop the fetcher if it proves to be problematic.

I think it should be doable to move all in-tree pnpm packages to `fetchPnpmCache` and check for issues (at least build failures). I'll work on a script, hopefully it's not too much work.

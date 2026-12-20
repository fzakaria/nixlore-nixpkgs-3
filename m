From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps is broken and should be removed
Date: Sun, 20 Dec 2026 19:40:07 +0000
Message-ID: <605171.c7893247206@nixpkgs.nixlore.dev>
In-Reply-To: <605171@nixpkgs.nixlore.dev>
References: <605171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605171#issuecomment-7893247206
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220194007.CdrLE1UTZ9fCPzGSUegpZRl1m-zvLEqPkbq5LNy5oOk@z>

> `pnpm-mirror` shouldn't belong to [@Scrumplex](https://github.com/Scrumplex)

I agree that long-term it'd be nice to see other maintainers and/or transfer to an org, but I don't think that blocks initial adoption.

If you're currently the sole maintainer, it is fine for it to be on your GH account. If it is simple, well maintained, and has a clear use-case (`fetchPnpmCache`), then it fits the [normal criteria](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) for packaging/using within nixpkgs.

Even in a worst-case scenario where you and your account become inactive, that still doesn't block nixpkgs as we can switch the nixpkgs package to any well-maintained upstream (including a fork).

The bigger concern for adopting `pnpm-mirror` into a core part of nixpkgs tooling would be the usual supply chain trust issues for small/new projects. Personally, I'd suggest that you're already trusted to maintain this corner of nixpkgs, so you can be trusted to maintain related out-of-tree tooling.

I had a (super) quick look at `pnpm-mirror`; its `src` directory only has three source files[^1] and two 'spec' test files, so I agree it should be super trivial to maintain. I noticed renovate is keeping inputs up to date and CI is running builds & tests, which are all good indicators for easy long-term maintenance.

[^1]: 137, 55, 30 lines each, well structured and readable

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage Nightly 2026-09-13 -> Nightly 2026-12-18
Date: Sat, 19 Dec 2026 22:12:49 +0000
Message-ID: <591265.c7875635462@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265#issuecomment-7875635462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We only do the merge if the [`mergeable`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/mergeable) job is succeeding on hydra.

The `mergeable` jobset now builds, so this PR is formally ready for merge.

> If a [`maintained`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/maintained) package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)

I think we should change the process here: This made sense, when the `haskell-updates` branch was still merged into `master` directly. However, with the merge into `staging`, it's fine to notify maintainers *after* merge.

This has the advantage that maintainers can work off of a state where most important reverse dependencies have already been fixed. They will also not receive the many notifications the haskell-updates PRs produce, because they are only pinged *after* merge.

Especially now that we track Stackage Nightly, but have fewer resources available than ever in the haskell team, it's much more practical to just merge when most stuff has been fixed instead of putting in another week of delay. The longer we wait with the merge, the more changes will have accumulated on Hackage / Stackage Nightly, and the less likely the next iteration is going to be fast again as well.

I'm not sure how that would interact with marking packages as broken. First guess: We could probably just mark everything broken that reaches `master` and doesn't build by then.

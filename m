From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Thu, 18 Oct 2018 18:56:28 +0000
Message-ID: <48546.r166246544@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#pullrequestreview-166246544
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think we need to care about any errors for this command, because
- The result of `poolReady` is only used as a binary decision whether it's ready. If it's never ready, the code after `poolReady` still tries to import the pool, and if that fails the error will get reported. There's no situation where we'd lose an error from the `poolReady` phase, because the error will occur later anyways.
- `zpool import` doesn't do any writing, it just displays the available pools. As such, executing this command multiple times should result in the same error, so we aren't losing any unique errors by discarding its stderr, just duplicated ones that would occur later on anyways.

So this PR looks good to me, there's already enough non-trivial non-useless errors appearing on terminals all the time, let's try to keep the number of irrelevant ones down :)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>

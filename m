From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps is broken and should be removed
Date: Wed, 23 Dec 2026 00:35:44 +0000
Message-ID: <605171.c7973608505@nixpkgs.nixlore.dev>
In-Reply-To: <605171@nixpkgs.nixlore.dev>
References: <605171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605171#issuecomment-7973608505
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5. Drop after 27.05 branch-off

I'd actually argue we might want to drop it before 27.05 if we get it merged in time. Almost every version bump breaks it, it's quite useless unless you're refreshing the hash every time pnpm updates.
I don't think we want the maintenance burden of putting hacks together to fix upstream's slop for another 6 months if we can avoid it.

To ease the transition, we can even backport the new fetcher to 26.11, it's not a breaking change and I remember that being done with one of the rust cargo fetchers a few years back.

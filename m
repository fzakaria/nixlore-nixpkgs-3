From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.21.8-beta -> 0.22.0-beta
Date: Tue, 29 Dec 2026 10:37:44 +0000
Message-ID: <604385.c8182681614@nixpkgs.nixlore.dev>
In-Reply-To: <604385@nixpkgs.nixlore.dev>
References: <604385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604385#issuecomment-8182681614
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Go override is no longer needed because Go 1.27.5 reached master via #601400

I built it that way on x86_64-linux with your hashes: the build and check phase pass, and `lnd --version` and `lncli --version` both report 0.22.0-beta (I haven't tested a running node).

For 26.11 a `release-26.11` still has Go 1.27.4 and v1.27.5 should arrive with #606832. So, for backport the override is still needed until the #606832 is merged.

@prusnak It's a security release: https://lightning.engineering/posts/2026-12-18-lnd-0.22-launch/

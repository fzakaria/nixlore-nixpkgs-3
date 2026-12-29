From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.21.8-beta -> 0.22.0-beta
Date: Tue, 29 Dec 2026 19:19:07 +0000
Message-ID: <604385.c8197029647@nixpkgs.nixlore.dev>
In-Reply-To: <604385@nixpkgs.nixlore.dev>
References: <604385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604385#issuecomment-8197029647
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak @seberm PTAL. I opened backport PRs:
 - https://github.com/NixOS/nixpkgs/pull/609063 - for `release-26.11`. I added a package-local compiler override, since the branch is still on Go 1.27.4 and Go 1.27.5 should arrive with https://github.com/NixOS/nixpkgs/pull/606832.
 - https://github.com/NixOS/nixpkgs/pull/609069 - for `release-26.05`. The branch already has Go 1.27.5, but by default it uses Go 1.26, so I changed the package to use `buildGo127Module`.

I updated to 0.22 in both cases, not to 0.20.x and not to 0.21.x since there is no 0.21.x with the fixes released in 0.22. Everyone should use 0.22.

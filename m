From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 15:32:43 +0000
Message-ID: <609195.c8225832856@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8225832856
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230153243.1i0k1bBk8-i7F_GnyP4uMK_knmblfBMDrHMbcXKzcN4@z>

Yeah no a completely optional package should not be considered a channel blocker. The removal is not what broke your package, it simply allowed a broken state of your package to get by.

I think there's a good conversation to be had about making package breakages more visible to maintainers, but causing a release block is a terrible precedent. Maybe we can start by having Hydra automatically open issues for build failures and pinging the respective maintainers?

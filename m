From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Fri, 24 Nov 2017 20:09:38 +0000
Message-ID: <31965.c346890822@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-346890822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds OK to me.  In particular, that increase in `guessParallelism` will probably decrease the "oscillations" that I tend to see sometimes.

If we go ahead with this, it might be worth to make this value overridable like `--cores` is.  I sometimes use `-l` (via `--cores`) for setting poor man's priorities &ndash; setting it slightly higher for one job will make other jobs use just a single core each as long as the prioritized one can fill the load...

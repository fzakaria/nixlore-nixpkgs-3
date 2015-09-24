From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Thu, 24 Sep 2015 13:11:36 +0000
Message-ID: <9978.c142922388@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142922388
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to propose:
- Fold `nix-prefetch-zip` into `nix-prefetch-url`.
- Extend `nix-prefetch-url` to fetch from a Nix expression, e.g. `nix-prefetch-url -A firefox.src`. This would then work for all wrappers around `fetchurl` and `fetchzip` (like `fetchFromGitHub`) automatically.

From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: nix-prefetch-git with multiple refs
Date: Tue, 23 Jun 2026 17:11:47 +0000
Message-ID: <31200.c4781653104@nixpkgs.nixlore.dev>
In-Reply-To: <31200@nixpkgs.nixlore.dev>
References: <31200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31200#issuecomment-4781653104
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enhancement hasn't been implemented — nix-prefetch-git still takes a single --rev and clones once per invocation — but I don't think it's worth doing anymore.

The original pain was that hashing N refs of one repo meant N full clones. That's now handled by Nix's own git fetcher, which keeps a persistent object cache (~/.cache/nix/gitv3): the first ref pays the clone cost and every subsequent ref of the same repo reuses the cached objects. So you get the speedup via caching rather than a batch CLI:

nix flake prefetch "git+https://github.com/owner/repo?ref=v1.0" --json
nix flake prefetch "git+https://github.com/owner/repo?ref=v2.0" --json  # reuses cached objects

builtins.fetchGit / fetchTree behave the same way, and the niche "table of {version → hash}" workflow is generally better handled by an update script or a tool like nurl. Adding multi-ref batching to nix-prefetch-git would essentially duplicate the caching fetcher that fetchTree already is.

Suggesting this be closed as obsolete unless someone has a concrete use case the cached nix flake prefetch path doesn't cover.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 05 May 2020 16:56:56 +0000
Message-ID: <86699.rc420262587@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc419373721@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc419373721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r420262587
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/regenerate-hackage-packages.sh b/maintainers/scripts/regenerate-hackage-packages.sh
> @@ -0,0 +1,12 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p coreutils

I think nix-shell only works for changing the environment, so I don't think we can use it for all-cabal-hashes/hackage (as it doesn't provide any binaries or other things that can in there).
I adopted it for all other uses though. I did not find any rule specifying that maintainer scripts shall be executed with a specific working directory (the repo root seems to be the common assumption), maybe that should be noted somewhere?

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 04 May 2020 11:37:12 +0000
Message-ID: <86699.rc419373721@nixpkgs.nixlore.dev>
In-Reply-To: <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r419373721
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/regenerate-hackage-packages.sh b/maintainers/scripts/regenerate-hackage-packages.sh
> @@ -0,0 +1,12 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p coreutils

I'm not super familiar with the nix-shell scripts in nixpkgs, but shouldn't this ideally pass `-I nixpkgs=../../.` to `nix-shell` here so that a known version of `bash` and `coreutils` are being used?

Similarly, `hackage2nix` and `hackage` could probably be pulled from nixpkgs in a similar fashion.  No need to explicitly call `nix-build` in the script, right?

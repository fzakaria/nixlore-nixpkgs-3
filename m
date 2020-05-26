From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 01:06:05 +0000
Message-ID: <86699.rc430110342@nixpkgs.nixlore.dev>
In-Reply-To: <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430110342
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -7,6 +7,10 @@
>  # files.
>  self: super: {
>  
> +  # Used by maintainers/scripts/regenerate-hackage-packages.sh, and generated
> +  # from the latest master instead of the current version on Hackage.
> +  cabal2nix-latest = self.callPackage ./cabal2nix-latest.nix { };

If this `cabal2nix-latest` will only be used by the `regenerate-hackage-packages.sh`, then we could probably just use IFD with `callCabal2nix` to generate it here based on the current `master` in the cabal2nix repo.

That might be simpler than having to keep around `cabal2nix-latest.nix` and `update-cabal2nix-latest.sh`.

Or maybe you could even just use `callCabal2nix` directly in the `regenerate-hackage-packages.sh` file.

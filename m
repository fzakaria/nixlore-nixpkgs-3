From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 12:02:22 +0000
Message-ID: <86699.rc430359839@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430110342@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430359839
X-GitHub-Login: ghost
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

I don't think we want to use the current master of the cabal2nix repo because then the version isn't pinned anymore and the current `hackage-packages.nix` cannot be easily reproduced. We could IFD from a pinned tarball of the cabal2nix repo, but I didn't see a good reason to not have it prebuilt by Hydra instead of built by every user of the script.

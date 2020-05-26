From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 13:20:02 +0000
Message-ID: <86699.rc430405780@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430110342@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430405780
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

All statements I found declare that the file is generated from the current master of the nixos/cabal2nix, and this seems to be at least commonly the case.
Merging NixOS/cabal2nix#456 would ensure that this is always the case, as I'd argue it absolutely should be for purposes of reproducibility.
The changes in that PR also ensure that `cabal2nix-latest` is kept in line with the version of cabal2nix used to generate `hackage-packages.nix`.
The other PR, NixOS/cabal2nix#457, also updates `cabal2nix-latest` to the latest master but does not ensure that the checked out version of cabal2nix used to generate `hackage-packages.nix` actually corresponds to that - it would be on the person making the commit to not forget to push the appropriate version to Github beforehand.

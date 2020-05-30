From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 30 May 2020 04:05:12 +0000
Message-ID: <86699.rc432807850@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430110342@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r432807850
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

It looks like NixOS/cabal2nix#457 and NixOS/cabal2nix#456 have been closed.

Does that change the approach you want to take in this PR?

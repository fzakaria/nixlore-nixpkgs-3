From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 13:10:07 +0000
Message-ID: <86699.rc430399143@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430110342@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430399143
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

> I don't think we want to use the current master of the cabal2nix repo because then the version isn't pinned anymore and the current hackage-packages.nix cannot be easily reproduced. 

I was under the impression that peti would sometimes update `hackage-packages.nix` with different (in-developement?) versions of `cabal2nix`.

If that is the case, I don't know if we really get anything from keeping this cabal2nix-latest pinned here in nixpkgs.

Unless we have some sort of automatic update, it will be somewhat annoying to keep `cabal2nix-latest` up-to-date manually (or semi-automatically).

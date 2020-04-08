From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Wed, 08 Apr 2020 00:52:55 +0000
Message-ID: <84573.rc405197220@nixpkgs.nixlore.dev>
In-Reply-To: <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r405197220
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -45,6 +45,26 @@ self: super: {
> [...]
> +  # Fixed at head, but hasn't cut a release in awhile.
> +  darcs = doJailbreak (overrideCabal super.darcs (drv: {
> +    patches = [
> +      # cabal 3.0 support
> +      ( pkgs.fetchpatch {
> +        url = "https://raw.githubusercontent.com/input-output-hk/haskell.nix/9f8a6e3e5755e4b917686c6267b1135caf724f1f/patches/darcs-setup.patch";
> +        sha256 = "sha256-LJDc22EUHchm7hzVVs6LvG115T6OBAI8BdmsGK38GdE=";
> +      })

Could you add a little bit more about what this patch does (and why you're pulling it from haskell.nix and not the darcs upstream)?

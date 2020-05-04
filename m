From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 11:48:09 +0000
Message-ID: <86659.rc419378666@nixpkgs.nixlore.dev>
In-Reply-To: <86659.rc419185801@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.rc419185801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419378666
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1440,6 +1440,27 @@ self: super: {
> [...]
> +    } {};
> +    haskell-lsp = super.callHackageDirect {
> +      pkg = "haskell-lsp";
> +      ver = "0.19.0.0";
> +      sha256 = "1v0r57g2dhradnjnvp40jmv5swawg9k3d735kj50dca1gbx66y0c";
> +    } {
> +      inherit haskell-lsp-types;
> +    };

> But not change the .nix file for haskell-updates is annoying because then I can‘t even test if it‘s working right now. Or is it desired for me to run hackage2nix after changing the yaml?

I don't have a good suggestion for you.

However, there are people that are working on a way to make running `hackage2nix` easier:

https://github.com/NixOS/nixpkgs/pull/86699

-------------------------------------

One easy(?) thing you could do is send a PR adding the packages you need to `extra-packages`, wait for it to be merged in and hackage-packages.nix regenerated, and then send a second PR using those newly regenerated packages.

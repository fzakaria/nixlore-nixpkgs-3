From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak cachix build
Date: Mon, 02 Sep 2019 12:53:32 +0000
Message-ID: <67914.rc319945937@nixpkgs.nixlore.dev>
In-Reply-To: <67914@nixpkgs.nixlore.dev>
References: <67914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67914#discussion_r319945937
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -94,7 +94,7 @@ self: super: builtins.intersectAttrs super {
>    # Won't find it's header files without help.
>    sfml-audio = appendConfigureFlag super.sfml-audio "--extra-include-dirs=${pkgs.openal}/include/AL";
>  
> -  cachix = enableSeparateBinOutput super.cachix;
> +  cachix = enableSeparateBinOutput (appendPatch super.cachix ./patches/cachix-servant-0.16.2-compat.patch);

Is there anywhere to get this from upstream?

In general it seems like people don't like carrying patches around in the nixpkgs repo if it is possible to just `fetchpatch` them from some upstream repo.  If you grep for `fetchpatch` in nixpkgs, you find a lot of places doing this.

Of course, if it is not possible, then carrying the patch here is the only realistic option.

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak cachix build
Date: Mon, 02 Sep 2019 23:42:09 +0000
Message-ID: <67914.rc320055944@nixpkgs.nixlore.dev>
In-Reply-To: <67914.rc319945937@nixpkgs.nixlore.dev>
References: <67914@nixpkgs.nixlore.dev> <67914.rc319945937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67914#discussion_r320055944
X-GitHub-Login: marsam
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

sure, I've replace it with `fetchpatch`

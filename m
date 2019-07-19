From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add overrides for jsaddle projects
Date: Fri, 19 Jul 2019 23:58:37 +0000
Message-ID: <65048.rc305556371@nixpkgs.nixlore.dev>
In-Reply-To: <65048.patch.30a9da55a77f@nixpkgs.nixlore.dev>
References: <65048@nixpkgs.nixlore.dev> <65048.patch.30a9da55a77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65048#discussion_r305556371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -586,4 +586,10 @@ self: super: builtins.intersectAttrs super {
>    # Tests require internet
>    dhall_1_24_0 = dontCheck super.dhall_1_24_0;
>  
> +  jsaddle-wkwebview = overrideCabal super.jsaddle-wkwebview (old: {
> +    broken = false;

Remove `jsaddle-wkwebview` from the list of broken packages in `configuration-hackage2nix.nix` instead.

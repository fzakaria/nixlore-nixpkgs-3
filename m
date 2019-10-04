From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Fri, 04 Oct 2019 15:17:17 +0000
Message-ID: <70150.rc331555160@nixpkgs.nixlore.dev>
In-Reply-To: <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331555160
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -99,6 +99,12 @@ self: super: builtins.intersectAttrs super {
>  
>    niv = enableSeparateBinOutput super.niv;
>  
> +  # Ensure the necessary frameworks for Darwin.
> +  OpenAL = overrideCabal super.OpenAL (drv: {

Please use `haskell.lib.addExtraLibrary` to add that extra dependency.

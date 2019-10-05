From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Sat, 05 Oct 2019 13:39:49 +0000
Message-ID: <70150.rc331747048@nixpkgs.nixlore.dev>
In-Reply-To: <70150.rc331727719@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.rc331727719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331747048
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -99,6 +99,9 @@ self: super: builtins.intersectAttrs super {
>  
>    niv = enableSeparateBinOutput super.niv;
>  
> +  # Ensure the necessary frameworks for Darwin.
> +  OpenAL = addExtraLibrary super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.OpenAL);

If possible, the "best practices" are to use the functions provided in `pkgs/development/haskell/lib.nix`.

However there are a lot of places not using the functions provided.  Ideally they would all be fixed where possible.

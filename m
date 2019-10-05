From: "mujx" <mujx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Sat, 05 Oct 2019 11:53:28 +0000
Message-ID: <70150.rc331744225@nixpkgs.nixlore.dev>
In-Reply-To: <70150.rc331727719@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.rc331727719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331744225
X-GitHub-Login: mujx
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

No worries, I'm still new to nix so thanks for the patience. 

I'm a bit confused on what are the best practices regarding the overrides because both the `if-then` code and my original patch are already used.

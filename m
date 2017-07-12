From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Wed, 12 Jul 2017 19:28:25 +0000
Message-ID: <27336.rc127049160@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127037609@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127037609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127049160
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -211,7 +211,7 @@ stdenv.mkDerivation ({
>      configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
>  
>      # nativePkgs defined in stdenv/setup.hs
> -    for p in $nativePkgs; do
> +    for p in "${!nativePkgs[@]}"; do

~~Weird you would think, but I did build it.~~ ah building nevermind building stdenv wouldn't catch that. Thanks!

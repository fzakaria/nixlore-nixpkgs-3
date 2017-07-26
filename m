From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak stdenv
Date: Wed, 26 Jul 2017 14:53:19 +0000
Message-ID: <27650.rc129595566@nixpkgs.nixlore.dev>
In-Reply-To: <27650.patch.ea7d13cf1acc@nixpkgs.nixlore.dev>
References: <27650@nixpkgs.nixlore.dev> <27650.patch.ea7d13cf1acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27650#discussion_r129595566
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -211,7 +211,7 @@ stdenv.mkDerivation ({
>      configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
>  
>      # nativePkgs defined in stdenv/setup.hs
> -    for p in "''${!nativePkgs[@]}"; do
> +    for p in "''${nativePkgs[@]}"; do

What was that bang?

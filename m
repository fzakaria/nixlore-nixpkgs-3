From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 15:00:23 +0000
Message-ID: <26805.rc123878833@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc123874461@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc123874461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123878833
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -80,11 +80,11 @@ stdenv.mkDerivation rec {
>  
>    # Works around a bug with 8.26:
>    # Makefile:3440: *** Recursive variable 'INSTALL' references itself (eventually).  Stop.
> -  ${if hostPlatform == buildPlatform then null else "preInstall"} = ''
> +  preInstall = optionalString (hostPlatform == buildPlatform) ''

Indeed!

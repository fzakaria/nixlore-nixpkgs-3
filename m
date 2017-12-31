From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 02:04:04 +0000
Message-ID: <26805.rc159132460@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116458@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
> @@ -68,10 +68,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    # Note: Bison is needed because the patches above modify parse.y.
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [bison]
>      ++ optional (texinfo != null) texinfo
> -    ++ optional hostPlatform.isDarwin binutils
> -    ++ optional (hostPlatform != buildPlatform) buildPackages.stdenv.cc;
> +    ++ optional hostPlatform.isDarwin binutils;

None whatsoever.

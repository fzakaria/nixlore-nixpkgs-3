From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 20:46:08 +0000
Message-ID: <75798.rc361871266@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.15fb93ac4f9f@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.15fb93ac4f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361871266
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/double-conversion/default.nix b/pkgs/development/libraries/double-conversion/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];

I've opened #76659 to address this.

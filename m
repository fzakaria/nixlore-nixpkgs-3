From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dia: enable on darwin, 0.97 -> 2017-06-22
Date: Thu, 31 Aug 2017 06:14:57 +0000
Message-ID: <28776.rc136252865@nixpkgs.nixlore.dev>
In-Reply-To: <28776.patch.13d628d2d39f@nixpkgs.nixlore.dev>
References: <28776@nixpkgs.nixlore.dev> <28776.patch.13d628d2d39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28776#discussion_r136252865
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
> @@ -1,50 +1,43 @@
> [...]
> +libxslt, intltool, libart_lgpl, withGNOME ? false, libgnomeui,
> +gtk-mac-integration }:
>  
>  stdenv.mkDerivation rec {
> -  name = "dia-${minVer}.3";
> -  minVer = "0.97";
> +  name = "dia-${version}";
> +  version = "2017-06-22";

I  think it is recommended to write something like `0.97.3.20170622` just in case there is ever a `0.97.4`

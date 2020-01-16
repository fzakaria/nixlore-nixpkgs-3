From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce closure gnome-shell closure
Date: Thu, 16 Jan 2020 17:43:09 +0000
Message-ID: <77835.rc367559020@nixpkgs.nixlore.dev>
In-Reply-To: <77835.rc367551159@nixpkgs.nixlore.dev>
References: <77835@nixpkgs.nixlore.dev> <77835.rc367551159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77835#discussion_r367559020
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -118,6 +120,13 @@ in stdenv.mkDerivation rec {
>      "PKG_CONFIG=${pkgconfig}/bin/pkg-config"
>    ];
>  
> +  postFixup = ''
> +    for pc in $dev/lib/pkgconfig/*; do
> +      substituteInPlace $pc \
> +        --replace "$out/include" "$dev/include"
> +    done

Looks like that only works on lines starting with `includedir=`, but the gtkd pc files doesn't have any variables unfortunately.

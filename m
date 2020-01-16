From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce closure gnome-shell closure
Date: Thu, 16 Jan 2020 17:58:27 +0000
Message-ID: <77835.rc367566185@nixpkgs.nixlore.dev>
In-Reply-To: <77835.rc367551159@nixpkgs.nixlore.dev>
References: <77835@nixpkgs.nixlore.dev> <77835.rc367551159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77835#discussion_r367566185
X-GitHub-Login: worldofpeace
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

Ah right, so it's `cflags` and `libs`.
Can you comment this? I believe in the past gtkd's .pc files have gone through some problematic issues.

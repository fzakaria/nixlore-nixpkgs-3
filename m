From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: libdrm, mesa: convert to meson, bump to HEAD
Date: Fri, 15 Mar 2019 01:10:11 +0000
Message-ID: <57562.rc265820807@nixpkgs.nixlore.dev>
In-Reply-To: <57562@nixpkgs.nixlore.dev>
References: <57562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57562#discussion_r265820807
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -178,14 +172,19 @@ let self = stdenv.mkDerivation {
> [...]
>      # now fix references in .la files
> -    sed "/^libdir=/s,$out,$osmesa," -i $osmesa/lib/libOSMesa*.la
> +    if ! sed "/^libdir=/s,$out,$osmesa," -i $osmesa/lib/libOSMesa*.la ; then
> +      echo "FAILED" > $osmesa/failed
> +    fi
> +
> +    mkdir -p $dev/lib
> +    cp -a $out/lib/pkgconfig $dev/lib/pkgconfig

I'm not sure what all is going on here and/or is necessary. I sort of hacked at this to get it to build.

From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Sat, 04 Feb 2017 22:08:07 +0000
Message-ID: <22285.rc99476263@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99476263
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,38 @@
> [...]
> +    url = "https://github.com/scottdraves/${name}.git";
> +    rev = "598d93d90573b69559463567540aac8bc8a5b3f3";
> +    sha256 = "1zcn6q0dl0ip85b8b4kisc5lqjb1cs0hpzlx4l5995l6mhq9kxis";
>    };
>  
> -  buildInputs = [pkgconfig expat zlib libpng libjpeg xorg.xlibsWrapper xorg.libXv];
> +  buildInputs = with pkgs; [
> +    autoconf automake libtool wxGTK30 libav lua5_1 pkgconfig curl libpng xorg.libXrender

Instead of adding `autoconf` and `automake` and calling `./autogen.sh` you can just use the `autoreconfHook`.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Wed, 15 Aug 2018 00:06:55 +0000
Message-ID: <45045.rc210141042@nixpkgs.nixlore.dev>
In-Reply-To: <45045.patch.05506a27850c@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev> <45045.patch.05506a27850c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#discussion_r210141042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp-av/default.nix b/pkgs/development/libraries/gupnp-av/default.nix
> @@ -1,22 +1,29 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
>      homepage = http://gupnp.org/;
>      description = "A collection of helpers for building AV (audio/video) applications using GUPnP";
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licenses.gpl2;

I think it's [licenses.gpl2Plus](https://gitlab.gnome.org/GNOME/gupnp-av/blob/master/libgupnp-av/gupnp-av-enums.h#L9)

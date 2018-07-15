From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 07:21:34 +0000
Message-ID: <43523.rc202533676@nixpkgs.nixlore.dev>
In-Reply-To: <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202533676
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -38,15 +49,19 @@ stdenv.mkDerivation rec {
> [...]
> -  + optionalString stdenv.isLinux ''
> +  + lib.optionalString stdenv.isLinux ''
>      sed -i -e '/HAVE_X11_EXTENSIONS_XRANDR_H/c \
>        set(HAVE_X11_EXTENSIONS_XRANDR_H true)
>      ' CMakeLists.txt
>    '';
>  
> +  cmakeFlags = [ "-DOSX_TARGET_MAJOR=10" "-DOSX_TARGET_MINOR=7" ];

These cmake flags should only be applied on `darwin`.

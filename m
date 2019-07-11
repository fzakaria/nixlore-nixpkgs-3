From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-settings: Install desktop file and icon.
Date: Thu, 11 Jul 2019 18:30:19 +0000
Message-ID: <63851.rc302685387@nixpkgs.nixlore.dev>
In-Reply-To: <63851.rc302345176@nixpkgs.nixlore.dev>
References: <63851@nixpkgs.nixlore.dev> <63851.rc302345176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63851#discussion_r302685387
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -68,6 +68,14 @@ stdenv.mkDerivation rec {
>      ${lib.optionalString (!withGtk3) ''
>        rm -f $out/lib/libnvidia-gtk3.so.*
>      ''}
> +
> +    # Desktop file with icon.
> +    sed -i doc/nvidia-settings.desktop \
> +      -e "s|^Exec=.*$|Exec=nvidia-settings|" \
> +      -e "s|^Icon=.*$|Icon=nvidia-settings|" \

The template has substitution variables that are supposed to be replaced resulting in absolute paths:
```
Exec=__UTILS_PATH__/nvidia-settings
Icon=__PIXMAP_PATH__/nvidia-settings.png
```
In NixOS we usually avoid absolute paths in desktop files because some desktops copy the desktop file when making favorites, and the path breaks on an upgrade.

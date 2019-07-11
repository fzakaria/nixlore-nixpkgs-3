From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-settings: Install desktop file and icon.
Date: Thu, 11 Jul 2019 02:49:55 +0000
Message-ID: <63851.rc302345176@nixpkgs.nixlore.dev>
In-Reply-To: <63851.patch.eefef8dc67d8@nixpkgs.nixlore.dev>
References: <63851@nixpkgs.nixlore.dev> <63851.patch.eefef8dc67d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63851#discussion_r302345176
X-GitHub-Login: teto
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

why do you need to replace the value ? is it using a full path ?

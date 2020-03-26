From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Thu, 26 Mar 2020 23:11:00 +0000
Message-ID: <83410.rc398945595@nixpkgs.nixlore.dev>
In-Reply-To: <83410.patch.36aec4da811d@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev> <83410.patch.36aec4da811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#discussion_r398945595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -29,16 +30,20 @@ let
> [...]
> -      cp ${desktopItem}/share/applications/* $out/share/applications/
> -    '';
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  buildCommand = ''
> +    makeWrapper "${binary}/bin/ssb-patchwork" "$out/bin/ssb-patchwork" \
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \

this is an improper use of wrapGAppsHook.
Please read https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks, it exists so you don't have to do this.

It also should automatically wrap everything at `$out/bin`. If you make a symlink here for `${binary}/bin/ssb-patchwork $out/bin/ssb-patchwork` you shouldn't have to do anything.

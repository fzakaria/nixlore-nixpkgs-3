From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: set favorite-apps
Date: Wed, 14 Aug 2019 20:30:46 +0000
Message-ID: <66638.rc314068902@nixpkgs.nixlore.dev>
In-Reply-To: <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
References: <66638@nixpkgs.nixlore.dev> <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66638#discussion_r314068902
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -19,6 +19,7 @@ let
>      ''
>       mkdir -p $out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
>       cp -rf ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas*/glib-2.0/schemas/*.xml $out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
> +     cp -rf ${pkgs.gnome3.gnome-shell}/share/gsettings-schemas/gnome-shell*/glib-2.0/schemas/*.xml $out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
>  
>       ${concatMapStrings (pkg: "cp -rf ${pkg}/share/gsettings-schemas/*/glib-2.0/schemas/*.xml $out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas\n") cfg.extraGSettingsOverridePackages}

Could it perhaps make more sense to do something like
```suggestion
     ${concatMapStrings (pkg: "cp -rf ${pkg}/share/gsettings-schemas/*/glib-2.0/schemas/*.xml $out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas\n") (with pkgs; [gsettings-desktop-schemas gnome3.gnome-shell] ++ cfg.extraGSettingsOverridePackages)}
```

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add variable for overriding schemas
Date: Mon, 27 Nov 2017 09:52:08 +0000
Message-ID: <31683.rc153148260@nixpkgs.nixlore.dev>
In-Reply-To: <31683.patch.510737cca7ef@nixpkgs.nixlore.dev>
References: <31683@nixpkgs.nixlore.dev> <31683.patch.510737cca7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31683#discussion_r153148260
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -150,7 +150,7 @@ in {
>            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${mimeAppsList}/share
>  
>            # Override gsettings-desktop-schema
> -          export XDG_DATA_DIRS=${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides''${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
> +          export NIX_GSETTINGS_OVERRIDES_DIR=${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas

Could there be a use case where `$NIX_GSETTINGS_OVERRIDES_DIR` was set already before this command?

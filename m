From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 00:45:06 +0000
Message-ID: <67466.rc317422965@nixpkgs.nixlore.dev>
In-Reply-To: <67466.rc317418998@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.rc317418998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317422965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> +
> +      environment.variables.GNOME_SESSION_DEBUG = optionalString cfg.debug "1";
> +
> +      # Override default mimeapps
> +      environment.variables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
> +
> +      # Override GSettings schemas
> +      environment.variables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";

Ah, the function in glib is good. Will add that outside this pr.

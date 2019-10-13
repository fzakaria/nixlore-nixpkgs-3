From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Sun, 13 Oct 2019 12:43:05 +0000
Message-ID: <71079.rc334276578@nixpkgs.nixlore.dev>
In-Reply-To: <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r334276578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.gtk;
> +  gtk2 = cfg.enable && cfg.gtk2;
> +
> +  toGtk2Ini = key: value:

This is not an ini file either: https://gitlab.gnome.org/GNOME/gtk/blob/2.24.31/docs/reference/gtk/tmpl/gtkrc.sgml

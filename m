From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: split into common, flashback and 3
Date: Mon, 21 Jan 2019 18:52:34 +0000
Message-ID: <54415.rc249551762@nixpkgs.nixlore.dev>
In-Reply-To: <54415.patch.50d15e23cd33@nixpkgs.nixlore.dev>
References: <54415@nixpkgs.nixlore.dev> <54415.patch.50d15e23cd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54415#discussion_r249551762
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome-common.nix b/nixos/modules/services/x11/desktop-managers/gnome-common.nix
> @@ -0,0 +1,182 @@
> [...]
> +    services.flatpak.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
> +
> +    # If gnome3 is installed, build vim for gtk3 too.
> +    nixpkgs.config.vim.gui = "gtk3";
> +
> +    fonts.fonts = [ pkgs.dejavu_fonts pkgs.cantarell-fonts ];
> +
> +    environment.extraInit = ''

I'd like to quote https://github.com/NixOS/nixpkgs/pull/48637/files#r249038169 now for consideration

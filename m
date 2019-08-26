From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Mon, 26 Aug 2019 19:41:20 +0000
Message-ID: <67522.rc317765221@nixpkgs.nixlore.dev>
In-Reply-To: <67522.rc317763743@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.rc317763743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r317765221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -281,23 +286,22 @@ in
>        ];
>      })
>  
> +    # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-3-32/elements/core/meta-gnome-core-utilities.bst
>      (mkIf serviceCfg.core-utilities.enable {
>        environment.systemPackages = (with pkgs.gnome3; removePackagesByName [
> -        baobab eog epiphany evince gucharmap nautilus totem yelp gnome-calculator

Sure, though it's like this already because it adds many lines to an already long file.

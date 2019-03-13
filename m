From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Wed, 13 Mar 2019 10:18:02 +0000
Message-ID: <57414.rc265056873@nixpkgs.nixlore.dev>
In-Reply-To: <57414.rc264961633@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.rc264961633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r265056873
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/sway-config-no-nix-store-references.patch b/pkgs/applications/window-managers/sway/sway-config-no-nix-store-references.patch
> @@ -0,0 +1,21 @@
> [...]
> +@@ -21,8 +21,8 @@ set $menu dmenu_path | dmenu | xargs swaymsg exec
> + 
> + ### Output configuration
> + #
> +-# Default wallpaper (more resolutions are available in @datadir@/backgrounds/sway/)
> +-output * bg @datadir@/backgrounds/sway/Sway_Wallpaper_Blue_1920x1080.png fill
> ++# Default wallpaper
> ++#output * bg ~/.config/sway/backgrounds/Sway_Wallpaper_Blue_1920x1080.png fill

That's because most users (including me) will probably choose the default workflow from the wiki (https://github.com/swaywm/sway/wiki#configuration) which I also referred to in the documentation of the `enable` option:

> The suggested location for the sway configuration file is `~/.config/sway/config`. To begin configuring sway, create this directory and copy the default config.
> ```
> mkdir -p ~/.config/sway
> cp /etc/sway/config ~/.config/sway/
> $EDITOR ~/.config/sway/config
> ```
> Read the default config - it has comments that explain what each option does. Read `man 5 sway` for more information about each config command.

But then their copy won't get updated and the `/nix/store/` paths will eventually getting garbage collected. And I also stopped installing the default wallpapers into `/nix/store/` but we could revert that.

`~/.config/sway/backgrounds/Sway_Wallpaper_Blue_1920x1080.png` is not optimal but I kept it as an example.

An alternative would be to install the default wallpapers e.g. into `/run/current-system/sw/share/sway/wallpapers` if we want to keep them.
**Edit**: Or e.g. `/run/current-system/sw/share/backgrounds/sway` which would be the default location.

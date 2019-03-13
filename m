From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Wed, 13 Mar 2019 03:13:43 +0000
Message-ID: <57414.rc264961633@nixpkgs.nixlore.dev>
In-Reply-To: <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264961633
X-GitHub-Login: colemickens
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

Why is this done? The files are installed in the store path, right?

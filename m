From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Thu, 23 Jan 2020 02:51:26 +0000
Message-ID: <78346.rc369911156@nixpkgs.nixlore.dev>
In-Reply-To: <78346.patch.78d83650df6e@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev> <78346.patch.78d83650df6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#discussion_r369911156
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -68,21 +77,18 @@ in
> [...]
> +          manage = "desktop";
> +          start = d.start
> +          + optionalString (needBGCond d) ''
> +            if [ -e $HOME/.background-image ]; then
> +              ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
> +            else
> +              # Use a solid black background as fallback
> +              ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black

I don't think this should have a fallback code path, in other desktop environments I noticed it being a solid black wallpaper when it should be the texture used from the window manager. Feels extra.

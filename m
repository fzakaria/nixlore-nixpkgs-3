From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Thu, 23 Jan 2020 04:22:31 +0000
Message-ID: <78346.rc369925943@nixpkgs.nixlore.dev>
In-Reply-To: <78346.rc369911156@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev> <78346.rc369911156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#discussion_r369925943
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

I'm actually wondering why I ran into that in the first place.
It happened with desktopManagers that didn't use `services.xserver.desktopManager.session` to have the `bgSupport` attribute.

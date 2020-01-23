From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Thu, 23 Jan 2020 03:58:49 +0000
Message-ID: <78346.rc369922268@nixpkgs.nixlore.dev>
In-Reply-To: <78346.rc369911156@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev> <78346.rc369911156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#discussion_r369922268
X-GitHub-Login: infinisil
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

Yeah probably just removing that is a better solution. I'm mainly wondering then why it's there in the first place.

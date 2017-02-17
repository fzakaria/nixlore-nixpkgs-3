From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 15:53:25 +0000
Message-ID: <22888.rc101785011@nixpkgs.nixlore.dev>
In-Reply-To: <22888.rc101776594@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev> <22888.rc101776594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#discussion_r101785011
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
> @@ -4,11 +4,17 @@
> [...]
> +
>  }:
>  
> +assert enableHicolorTheme -> hicolor_icon_theme !=null;
> +
>  let
>    version = "4.0";
> +  available = x: x != null;

@vcunat that is weird, but your right seems I did, but don't remember doing it lol;

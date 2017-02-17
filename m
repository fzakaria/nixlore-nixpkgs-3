From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 16:33:18 +0000
Message-ID: <22888.rc101793943@nixpkgs.nixlore.dev>
In-Reply-To: <22888.patch.85bb9370949d@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev> <22888.patch.85bb9370949d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#discussion_r101793943
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
> @@ -4,28 +4,23 @@
> [...]
> +enableHicolorTheme ? false
> +
>  }:
>  
> -let
> -  version = "4.0";
> -in with luaPackages;
> +assert enableHicolorTheme -> hicolor_icon_theme !=null;

You don't actually _use_ `hicolor_icon_theme` anywhere (or I'm just very sleepy but browser search seems to agree with me).

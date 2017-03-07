From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: fix qtsvg attribute
Date: Tue, 07 Mar 2017 15:51:50 +0000
Message-ID: <23588.rc104701280@nixpkgs.nixlore.dev>
In-Reply-To: <23588.patch.d12635370b4f@nixpkgs.nixlore.dev>
References: <23588@nixpkgs.nixlore.dev> <23588.patch.d12635370b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23588#discussion_r104701280
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
> @@ -71,7 +71,7 @@ let
>        pkgs.lxmenu-data
>        pkgs.menu-cache
>        pkgs.openbox # default window manager
> -      qt5.qtsvg # provides QT5 plugins for svg icons
> +      pkgs.qt5.qtsvg # provides QT5 plugins for svg icons

I think it would be more correct to use `qtsvg` instead of `pkgs.qt5.qtsvg` here. Can you verify that works?

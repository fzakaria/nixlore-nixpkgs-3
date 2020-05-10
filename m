From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Sun, 10 May 2020 13:21:01 +0000
Message-ID: <84542.rc422644915@nixpkgs.nixlore.dev>
In-Reply-To: <84542.patch.381667a4b3ca@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.patch.381667a4b3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r422644915
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/0002-absolute-wallpaper-install-dir.patch b/pkgs/desktops/plasma-5/plasma-workspace/0002-absolute-wallpaper-install-dir.patch
> @@ -8,15 +8,16 @@ Subject: [PATCH 2/2] absolute-wallpaper-install-dir
> [...]
> -@@ -2,4 +2,4 @@
> +@@ -4,5 +4,5 @@ logo=${KDE_INSTALL_FULL_DATADIR}/sddm/themes/breeze/default-logo.svg
>   type=image
>   color=#1d99f3
>   fontSize=10
> --background=${CMAKE_INSTALL_PREFIX}/${WALLPAPER_INSTALL_DIR}/Next/contents/images/5120x2880.png
> +-background=${KDE_INSTALL_FULL_WALLPAPERDIR}/Next/contents/images/5120x2880.jpg
>  +background=${NIXPKGS_BREEZE_WALLPAPERS}/Next/contents/images/5120x2880.png

Hey, there's a whoopsie here. Notice how the upstream format changed to jpg.

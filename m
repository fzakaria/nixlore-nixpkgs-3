From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Fri, 25 Jan 2019 21:08:57 +0000
Message-ID: <54584.rc251136614@nixpkgs.nixlore.dev>
In-Reply-To: <54584.rc251133586@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev> <54584.rc251133586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#discussion_r251136614
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix
> @@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
>      "-Dudev_dir=${placeholder "out"}/lib/udev"
>    ];
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(--set GSD_BACKLIGHT_HELPER "/run/wrappers/bin/gsd-backlight-helper")

Sorry I don't follow.

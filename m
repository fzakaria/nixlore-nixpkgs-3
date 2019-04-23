From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: fix #14168
Date: Tue, 23 Apr 2019 14:08:34 +0000
Message-ID: <57620.rc277696864@nixpkgs.nixlore.dev>
In-Reply-To: <57620.rc277422833@nixpkgs.nixlore.dev>
References: <57620@nixpkgs.nixlore.dev> <57620.rc277422833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57620#discussion_r277696864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix
> @@ -93,6 +94,12 @@ stdenv.mkDerivation rec {
>      "-Dudev_dir=${placeholder "out"}/lib/udev"
>    ];
>  
> +  # So the polkit policy can reference /run/current-system/sw/bin/gsd-backlight-helper
> +  postFixup = ''
> +    mkdir $out/bin
> +    ln -s $out/libexec/gsd-backlight-helper $out/bin/gsd-backlight-helper

Yeah thought of that too. It'd be cleaner but I don't see it happening soon where `gnome-settings-daemon` wouldn't be in `environment.systemPackages`. (thusly needing that).

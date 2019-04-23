From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: fix #14168
Date: Tue, 23 Apr 2019 13:46:36 +0000
Message-ID: <57620.rc277684954@nixpkgs.nixlore.dev>
In-Reply-To: <57620.rc277422833@nixpkgs.nixlore.dev>
References: <57620@nixpkgs.nixlore.dev> <57620.rc277422833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57620#discussion_r277684954
X-GitHub-Login: hedning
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

Could `pathsToLink = [ "/libexec/gsd-backlight-helper" ];` in `gnome-settings-daemon.nix` work? Seems somewhat cleaner to me, though not a big deal.

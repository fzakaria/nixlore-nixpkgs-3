From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Sat, 26 Jan 2019 16:14:14 +0000
Message-ID: <54584.rc251204186@nixpkgs.nixlore.dev>
In-Reply-To: <54584.rc251204041@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev> <54584.rc251204041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#discussion_r251204186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    environment.systemPackages = [ pkgs.gnome3.gnome-settings-daemon ];
> +
> +    services.udev.packages = [ pkgs.gnome3.gnome-settings-daemon ];
> +
> +    security.wrappers.gsd-backlight-helper.source = "${pkgs.gnome3.gnome-settings-daemon}/libexec/gsd-backlight-helper";
> +
> +    nixpkgs.overlays = [

I was thinking the same thing, but @jtojnar thought it would be an improvement.
Not sure if hydra will cache it and I don't have any details to support against it.

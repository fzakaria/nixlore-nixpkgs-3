From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: fix #14168
Date: Thu, 28 Mar 2019 17:48:40 +0000
Message-ID: <57620.rc270126129@nixpkgs.nixlore.dev>
In-Reply-To: <57620.rc265652599@nixpkgs.nixlore.dev>
References: <57620@nixpkgs.nixlore.dev> <57620.rc265652599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57620#discussion_r270126129
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -40,6 +40,8 @@ in
>  
>      services.udev.packages = [ cfg.package ];
>  
> +    security.wrappers.gsd-backlight-helper.source = "${pkgs.gnome3.gnome-settings-daemon}/libexec/gsd-backlight-helper";

Is this resolved with the latest version of this PR?

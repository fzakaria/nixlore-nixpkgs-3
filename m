From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: don't run as root
Date: Wed, 27 Mar 2019 21:34:28 +0000
Message-ID: <58458.rc269780042@nixpkgs.nixlore.dev>
In-Reply-To: <58458.rc269771897@nixpkgs.nixlore.dev>
References: <58458@nixpkgs.nixlore.dev> <58458.rc269771897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58458#discussion_r269780042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
> @@ -18,22 +18,23 @@ in {
> [...]
> +    environment.systemPackages = [ pkgs.colord ];
> +
>      services.dbus.packages = [ pkgs.colord ];
>  
>      services.udev.packages = [ pkgs.colord ];
>  
> -    environment.systemPackages = [ pkgs.colord ];
> +    systemd.packages = [ pkgs.colord ];

I have before to solve certain issues (certain environment variables needed to be set for a service).
It's also used to override the upstream services https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L912.

But yeah it could be limited in certain ways (maybe be worth seeing how).

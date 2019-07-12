From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Fri, 12 Jul 2019 02:32:53 +0000
Message-ID: <64575.rc302807587@nixpkgs.nixlore.dev>
In-Reply-To: <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev> <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#discussion_r302807587
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -15,38 +15,22 @@ in {
> [...]
> +
>      environment.systemPackages = [ pkgs.flatpak ];
> 
> -    services.dbus.packages = [ pkgs.flatpak pkgs.xdg-desktop-portal ] ++ cfg.extraPortals;
> +    services.dbus.packages = [ pkgs.flatpak ];
> 
> -    systemd.packages = [ pkgs.flatpak pkgs.xdg-desktop-portal ] ++ cfg.extraPortals;
> +    systemd.packages =       [ pkgs.flatpak ];

```suggestion
    systemd.packages = [ pkgs.flatpak ];
```

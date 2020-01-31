From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-graphical-gnome: updates
Date: Fri, 31 Jan 2020 02:15:50 +0000
Message-ID: <78935.rc373288907@nixpkgs.nixlore.dev>
In-Reply-To: <78935.rc373285175@nixpkgs.nixlore.dev>
References: <78935@nixpkgs.nixlore.dev> <78935.rc373285175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78935#discussion_r373288907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
> @@ -10,10 +9,17 @@ with lib;
> [...]
> -  services.xserver.displayManager.gdm.autoLogin = {
> +  # wayland can be problematic for some hardware
> +  services.xserver.displayManager.defaultSession = "gnome-xorg";
> +
> +  services.xserver.displayManager.gdm = {
>      enable = true;
> -    user = "root";
> +    # This might be problematic on a live system

`Suspend the machine after inactivity.`, they could run into the issue with remote connections maybe?
It might be a problem for the installer media to have an incongruent configuration versus someone just using `gnome3.enable`. But I'm betting if we get the iso we can seed the generated configuration.nix from nixos-install with a comment about this option.

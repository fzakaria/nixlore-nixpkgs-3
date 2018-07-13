From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Fri, 13 Jul 2018 06:54:06 +0000
Message-ID: <42610.rc202258578@nixpkgs.nixlore.dev>
In-Reply-To: <42610.rc198119066@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.rc198119066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r202258578
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
> @@ -33,46 +26,17 @@ with lib;
> [...]
> -  in ''
> -    mkdir -p /root/Desktop
> -    ln -sfT ${desktopFile} /root/Desktop/nixos-manual.desktop
> -    cp ${pkgs.gnome3.gnome-terminal}/share/applications/gnome-terminal.desktop /root/Desktop/gnome-terminal.desktop
> -    chmod a+rx /root/Desktop/gnome-terminal.desktop
> -    cp ${pkgs.gparted}/share/applications/gparted.desktop /root/Desktop/gparted.desktop
> -    chmod a+rx /root/Desktop/gparted.desktop
> +    ln -sfT ${pkgs.gnome3.gnome-terminal}/share/applications/gnome-terminal.desktop /home/nix-live/Desktop/gnome-terminal.desktop

Ok. My solution for now is to remove gnome desktop entries and let someone more familiar with gnome take care of improving that installer.

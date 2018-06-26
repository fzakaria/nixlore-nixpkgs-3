From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Tue, 26 Jun 2018 12:13:23 +0000
Message-ID: <42610.rc198119066@nixpkgs.nixlore.dev>
In-Reply-To: <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r198119066
X-GitHub-Login: jtojnar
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

GNOME does not have desktop by default so I guess this is moot. You would need something like:

```nix
services.xserver.desktopManager.gnome3 = {
  extraGSettingsOverridePackages = with pkgs; [ gnome3.gnome_shell ];
  extraGSettingsOverrides = ''
    [org/gnome/shell]
    favorite-apps=['firefox.desktop', 'nixos-manual.desktop', 'gparted.desktop', 'org.gnome.Terminal.desktop']
  '';
};
```

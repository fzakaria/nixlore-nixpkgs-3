From: "candeira" <candeira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 not found when upgrading from 18.03 to 18.09
Date: Tue, 18 Sep 2018 08:18:52 +0000
Message-ID: <46818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46818
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Error says gnome3 Desktop Manager is not found when trying to upgrade from 18.03 to 18.09.

### Steps to reproduce

- Take a running 18.03 system, and:
```
[root@desire:/etc/nixos]# nix-channel --add https://nixos.org/channels/nixos-18.09 nixos

[root@desire:/etc/nixos]# nix-channel --update nixos
unpacking channels...

[root@desire:/etc/nixos]# nixos-rebuild switch
building Nix...
building the system configuration...
trace: Default desktop manager (gnome3) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "xterm";
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  gnome-session-3.28.1
```

## Technical details

```
[root@desire:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 18.03.git.dbdcdd3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(kandinski): `"nixos-18.09-18.09beta230.32c008a946c"`
 - channels(root): `"nixos-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

The relevant part of /etc/nixos/configuration.nix:

```
  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    layout = "us";
    # xkbOptions = "eurosign:e";

    # Use GDM to login and switch between Gnome and XMonad
    displayManager.gdm.enable = true;

    # Enable the KDE Desktop Environment.
    # services.xserver.displayManager.sddm.enable = true;
    # services.xserver.desktopManager.plasma5.enable = true;
    # Or Gnome...
    desktopManager = {
      gnome3.enable = true;
      default = "gnome3";
    };

    # Enable XMonad Desktop Environment
    windowManager.xmonad = {
      enable = true;
      enableContribAndExtras = true;
      extraPackages = haskellPackages: [
        haskellPackages.xmonad-contrib
        haskellPackages.xmonad-extras
        haskellPackages.xmonad
      ];
    };
    windowManager.default = "xmonad";
    
    # Trackpad just in case, while I make trackpoint work
    synaptics = {
      enable = true;
      minSpeed = "0.8";
      maxSpeed = "1.4";
      accelFactor = "0.05";
      tapButtons = false;
      twoFingerScroll = true;
    };
    
    # Incompatible with Synaptics
    libinput.enable = false;
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46818

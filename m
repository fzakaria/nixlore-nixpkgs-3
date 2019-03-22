From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modprobe vboxsf breaks boot
Date: Fri, 22 Mar 2019 14:56:30 +0000
Message-ID: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am occasionally running NixOS unstable in VirtualBox but after I updated (2018-07-06 → 2019-03-22), it no longer boots:

```
Mar 22 14:39:17 nixos stage-1-init: loading module vboxsf...
Mar 22 14:39:17 nixos kernel: vboxsf: loading out-of-tree module taints kernel.
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTMemTmpFree (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuestIDC (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRequest (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRelease (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTLogRelGetDefaultInstanceEx (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTStrCopy (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTErrConvertToErrno (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexCreate (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexDestroy (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTAssertShouldPanic (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTLogLoggerEx (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTMemTmpAllocTag (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTAssertMsg1Weak (err -2)
Mar 22 14:39:17 nixos kernel: vboxsf: Unknown symbol VBoxGuest_RTAssertMsg2Weak (err -2)
Mar 22 14:39:17 nixos stage-1-init: modprobe: ERROR: could not insert 'vboxsf': Unknown symbol in module, or unknown parameter (see dmesg)
```

## Possible cause

Recent Alpine ML post suggests it might be a collision with linux-virt:

https://lists.alpinelinux.org/alpine-devel/6417.html

## Configuration

```nix
{ config, pkgs, ...}: {
  boot.loader.grub.device = "/dev/sda";

  services.openssh = {
    enable = true;
    permitRootLogin = "no";
    passwordAuthentication = false;
  };
  virtualisation.virtualbox.guest.enable = true;

  services.xserver.enable = true;
  services.xserver.layout = "cz";
  services.xserver.xkbVariant = "qwerty";
  services.xserver.xkbOptions = "compose:caps";

  # Enable the Desktop Environment.
  services.xserver.displayManager.gdm = {
    enable = true;
    autoLogin = {
      enable = true;
      user = "moi";
    };
  };
  services.xserver.desktopManager.gnome3 = {
    enable = true;
  };

  environment.gnome3.excludePackages = with pkgs.gnome3; builtins.filter (x: x != nautilus && x != gedit) optionalPackages;

  environment.systemPackages = with pkgs; [
    firefox
    gnome3.gnome-tweaks
    gnome3.gedit
    sublime3
    gitAndTools.diff-so-fancy
    gitAndTools.gitFull
    gitg
    gnomeExtensions.dash-to-dock
    sequeler
  ];

  fileSystems = {
    "/" = {
      label = "nixos";
    };

    "/home/moi/Documents" = {
      fsType = "vboxsf";
      device = "Documents";
      options = ["rw" "uid=1000"];
      noCheck = true;
    };
  };

  # system.fsPackages = [
  #  config.boot.kernelPackages.virtualboxGuestAdditions
  # ];

  users = {
    extraUsers.moi = {
      isNormalUser = true;
      uid = 1000;
      extraGroups = [ "vboxsf" "wheel" "networkmanager" ];
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
      ];
      password = "";
    };
  };

  programs = {
    fish = {
      enable = true;
    };
  };


  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  system.stateVersion = "18.03";

  users.defaultUserShell = pkgs.fish;
  users.mutableUsers = false;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58127

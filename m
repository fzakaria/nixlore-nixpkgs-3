From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start gdm with gnome 3.20
Date: Wed, 08 Jun 2016 11:23:36 +0000
Message-ID: <16063.c224561235@nixpkgs.nixlore.dev>
In-Reply-To: <16063@nixpkgs.nixlore.dev>
References: <16063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16063#issuecomment-224561235
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration is now limited to the following, and it still doesn't work (if I replace `gnome3_20` by `gnome3_18`, I can see GDM without problem). The only difference I see with `gnome3_20-gdm.nix` is the autologin.
``` nix
{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      grub.device = "/dev/sda";
    };
  };

  fileSystems."/home" =
    { device = "/dev/disk/by-label/HOME";
      fsType = "ext4";
    };

  environment.gnome3.packageSet = pkgs.gnome3_20;

  nixpkgs.config.allowUnfree = true;

  services = {
    journald.rateLimitBurst = 0;
    journald.rateLimitInterval = "0";

    xserver.enable = true;

    xserver.displayManager.gdm.enable = true;
    xserver.desktopManager.gnome3.enable = true;
  };

  # Make sure the only way to add users/groups is to change this file
  users.mutableUsers = false;

  # Add myself as a super user
  users.extraUsers.cassou = {
    isNormalUser = true;
    uid = 1000;
    home = "/home/cassou";
    description = "Damien Cassou";
    extraGroups = [ "wheel" "networkmanager" "vboxusers" "docker" "audio" ];
    hashedPassword = "<something here>";
  };
}
```

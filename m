From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LUKS / LVM boot failure -- excess mounts?
Date: Sat, 07 Jun 2014 22:19:29 +0000
Message-ID: <2867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2867
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disc has two partitions:
1. sda1 /boot
2. sda2 LUKS containing:
   1. LVM vg world containing:
      1. LVM lv root
      2. LVM lv home
      3. LVM lv swap

Boot fails as follows:
http://imgur.com/68hRKiD

Note that I've had to enter the passphrase thice, instead of once.

configuration.nix:
```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  # Define on which hard drive you want to install Grub.
  boot.loader.grub.device = "/dev/sda";

  boot.initrd.supportedFilesystems = [ "xfs" ];

  boot.initrd.luks.cryptoModules = [ "aes" "xts" "sha512" ];
  boot.initrd.luks.mitigateDMAAttacks = true;
  boot.initrd.luks.devices = [
    { name = "world-root"; device = "/dev/sda2"; preLVM = true; }
    { name = "world-swap"; device = "/dev/sda2"; preLVM = true; }
    { name = "world-home"; device = "/dev/sda2"; preLVM = true; }
  ];

  fileSystems."/boot" = { device = "/dev/sda1";              fsType = "ext4"; };
  fileSystems."/home" = { device = "/dev/mapper/world-home"; fsType = "xfs"; };

  swapDevices = [ { device = "/dev/mapper/world-swap"; } ];

  networking.hostName = "betelheise"; # Define your hostname.
  networking.interfaces.enp3s0 = { ipAddress = "10.128.0.2"; prefixLength = 16; };
  networking.defaultGateway = "10.128.0.1";
  networking.nameservers = [ "10.128.0.1" ];

  networking.firewall.enable = true;
  networking.firewall.allowPing = true;
  networking.tcpcrypt.enable = true;

  networking.enableIPv6 = false;

  # networking.wireless.enable = true;  # Enables wireless.

  # Select internationalisation properties.
  i18n = {
    consoleFont = "lat9w-16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
  };

  # List packages installed in system profile. To search by name, run:
  # -env -qaP | grep wget
  # environment.systemPackages = with pkgs; [
  #   wget
  # ];

  nix.binaryCaches = [ "http://cache.nixos.org/" ];
  # nix.binaryCaches = [];
  nix.trustedBinaryCaches = [];
  nix.readOnlyStore = true;
  nix.useChroot = true;


  nixpkgs.config.allowUnfree = true;

  programs.bash.enableCompletion = true;


  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  services.nixosManual.showManual = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us,ru";
  services.xserver.xkbOptions = "eurosign:e, grp:caps_toggle";

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.driSupport32Bit = true;

  # Enable the KDE Desktop Environment.
  # services.xserver.displayManager.kdm.enable = true;
  # services.xserver.desktopManager.kde4.enable = true;

  users.mutableUsers = false;
  security.initialRootPassword = "<edited>";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.extraGroups.deepfire = {
    gid = 1000;
  };
  users.extraUsers.deepfire = {
    name = "deepfire";
    group = "deepfire";
    hashedPassword = "<edited>";
    uid = 1000;
    extraGroups = [ "wheel" ];
    createHome = true;
    home = "/home/deepfire";
    shell = "/run/current-system/sw/bin/bash";
  };

}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2867

From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xserver memory leak
Date: Wed, 14 Jun 2017 10:32:40 +0000
Message-ID: <26567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26567
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Noticed this a few times, but never had time to look into it. Maybe some hints can be given, what to look for next time this happens.

### Steps to reproduce
Use Nixos desktop as usual (in my case with xmonad) and wait. after a few days of usage, even if i close all apps, `X` will consume more memory with every passing day.

Hardware:
```
$ lspci
00:00.0 Host bridge: Intel Corporation Skylake Host Bridge/DRAM Registers (rev 07)
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 530 (rev 06)
00:14.0 USB controller: Intel Corporation Sunrise Point-H USB 3.0 xHCI Controller (rev 31)
00:16.0 Communication controller: Intel Corporation Sunrise Point-H CSME HECI #1 (rev 31)
00:16.3 Serial controller: Intel Corporation Sunrise Point-H KT Redirection (rev 31)
00:17.0 SATA controller: Intel Corporation Sunrise Point-H SATA controller [AHCI mode] (rev 31)
00:1f.0 ISA bridge: Intel Corporation Sunrise Point-H LPC Controller (rev 31)
00:1f.2 Memory controller: Intel Corporation Sunrise Point-H PMC (rev 31)
00:1f.3 Audio device: Intel Corporation Sunrise Point-H HD Audio (rev 31)
00:1f.4 SMBus: Intel Corporation Sunrise Point-H SMBus (rev 31)
00:1f.6 Ethernet controller: Intel Corporation Ethernet Connection (2) I219-LM (rev 31)
```

all possibly relevant parts of my config:
```
{ config, pkgs, ... }:

{
  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" ];
  boot.extraModulePackages = [ ];
  boot.initrd.availableKernelModules = [ "ahci" "i8042" ];
  boot.kernelModules = [ "msr" "kvm-intel" "virtio" "tun" "cpufreq_stats" "radeon" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [
    "video.use_native_backlight=1"
    "acpi_backlight=vendor"
    "zswap.enabled=1"
    "zswap.max_pool_percent=15"
    "zswap.compressor=lz4"
    "zswap.zpool=zsmalloc"
    "zcache"
    "intel_iommu=on"
  ];

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 2;

  boot.tmpOnTmpfs = true;

  gnu = false;

  hardware.cpu.intel.updateMicrocode = true;
  hardware.enableAllFirmware = true;

  hardware.opengl.s3tcSupport = true;
  hardware.opengl.driSupport = true;
  hardware.opengl.driSupport32Bit = true;

  hardware.pulseaudio.enable = true;
  hardware.pulseaudio.package = pkgs.pulseaudioFull;
  hardware.pulseaudio.support32Bit = true;

  i18n = {
      consoleKeyMap = "us";
      defaultLocale = "en_US.UTF-8";
  };

  networking.firewall = {
    allowedTCPPorts = [ 22 80 443 8080 ];
    allowedUDPPorts = [ 22 ];
    checkReversePath = true;
    enable = false;
  };

  nixpkgs.config.allowUnfree = true;

  powerManagement.enable = true;
  powerManagement.cpuFreqGovernor = "powersave";

  services.dbus.enable = true;

  services.timesyncd.enable = true;

  services.redshift.brightness.night = "0.8";
  services.redshift.enable = true;
  services.redshift.latitude = "48.196045";
  services.redshift.longitude = "16.364028";

  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.enable = true;
  services.xserver.layout = "us"; 
  services.xserver.libinput.enable = true;
  services.xserver.videoDrivers = [ "intel" ];
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.windowManager.default = "xmonad";
  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.windowManager.xmonad.enableContribAndExtras = true;
  services.xserver.xkbOptions = "eurosign:e";

  system.autoUpgrade.channel = "https://nixos.org/channels/nixos-unstable";
  system.autoUpgrade.enable = true;

  time.hardwareClockInLocalTime = false;
  time.timeZone = "Europe/Vienna";
```

## Technical details

* System: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26567

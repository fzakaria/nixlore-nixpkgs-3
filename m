From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf breaks boot
Date: Sat, 23 Mar 2019 11:12:34 +0000
Message-ID: <58127.c475861000@nixpkgs.nixlore.dev>
In-Reply-To: <58127@nixpkgs.nixlore.dev>
References: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-475861000
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens with release-19.03 , at least since the update of kernel 4.14 to 4.19.

Here's my `configuration.nix` :

```nix
{ pkgs, ... }: {
  imports = [ ./hardware-configuration.nix ];
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";
  environment.systemPackages = with pkgs;
    [ vim socat git ];
  system.stateVersion = "19.03";
}
```

...and my `hardware-configuration.nix` :

```nix
{ config, lib, pkgs, ... }: {
  imports = [ ];
  boot.initrd.availableKernelModules = [ "ata_piix" "xhci_pci" "ahci" "sd_mod" "sr_mod" ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/f1686da0-a9c8-4be3-a095-653ee6f5321c";
    fsType = "btrfs";
  };
  swapDevices = [ ];
  nix.maxJobs = lib.mkDefault 4;
  virtualisation.virtualbox.guest.enable = true;
}
```

Interestingly, it does *not* happen when I use ext4 for the root-fs. Maybe loading the btrfs kernel module causes something that breaks vboxsf.

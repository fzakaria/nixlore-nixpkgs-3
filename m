From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 23 Jun 2016 15:54:42 +0000
Message-ID: <16460.c228096018@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228096018
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `hardware-configuration.nix`, which I edited a tiny bit: removing swap and moving fs options to `configuration.nix`:
```
{ config, pkgs, ... }:

{
  imports =
    [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
    ];

  boot.initrd.availableKernelModules = [ "ahci" "ohci_pci" "ehci_pci" "pata_atiixp" "pata_jmicron" "firewire_ohci" "usbhid" ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/mapper/SfricBtrSec";
      fsType = "btrfs";
      #options = "subvol=nixos_root";
    };

  fileSystems."/tmp" =
    { device = "tmpfs";
      fsType = "tmpfs";
    };

  fileSystems."/home" =
    { device = "/dev/mapper/SfricBtrSec";
      fsType = "btrfs";
      #options = "subvol=home";
    };

  fileSystems."/btr" =
    { device = "/dev/mapper/SfricBtrSec";
      fsType = "btrfs";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/4a621c7a-c1f9-4ce1-a0e5-8acdde829dae";
      fsType = "ext2";
    };

  nix.maxJobs = 3;
}
```

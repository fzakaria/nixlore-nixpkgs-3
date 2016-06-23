From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 23 Jun 2016 15:52:40 +0000
Message-ID: <16460.c228095447@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228095447
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `configuration.nix` (simplified for debugging):

```
{config, pkgs, ...}:

{
  imports =
  [
    ./hardware-configuration.nix
  ];

  boot =
  {
    initrd =
    { luks.devices =
      [
        { device = "/dev/sdb2"; name = "SfricBtrSec"; }
        { device = "/dev/sda2"; name = "KfricBtrSec"; }
      ];
      supportedFilesystems = [ "btrfs" ];
    };

    loader.grub =
    { device = "/dev/sdb";
      enable = true;
    };

    postBootCommands = "${pkgs.cryptsetup}/sbin/cryptsetup create -d /dev/urandom cswap /dev/disk/by-partuuid/1a2a682c-5001-4088-922e-70819ed67f37 && mkswap /dev/mapper/cswap && swapon /dev/mapper/cswap";
  };

  fileSystems =
  {
    # Filesystems mounted at boot are defined hardware-configuration.nix, but
    # we add some extra options here.

    # More space on tmpfs.
    "/tmp".options = "size=16g";

    # Options that will hopefully improve btrfs performance.
    "/".options = "autodefrag,noatime,subvol=nixos_root";
    "/home".options = "autodefrag,noatime,subvol=home";
    "/btr".options = "autodefrag,noatime";
  };

  networking =
  {
    hostName = "angel-nixos";
  };

  services =
  { openssh =
    {
      enable = true;
      ports = [ 22 7549 ];
    };
  };
}
```

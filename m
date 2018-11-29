From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove perl dependency in activation scripts
Date: Thu, 29 Nov 2018 00:05:13 +0000
Message-ID: <51198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51198
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Approximately 10 percent of a minimal nixos install is perl, perhaps we could remove this somehow.

Not critical, feel free to close the issue if this is not the right place for that.

### Steps to reproduce

Use a config like:
```
{ config, lib, ... }:
{
    imports = [
        <nixpkgs/nixos/modules/profiles/minimal.nix>
        <nixpkgs/nixos/modules/profiles/headless.nix>
        <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
    ];

    fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      autoResize = true;
    };

    boot.growPartition = true;
    boot.loader.grub.device = "/dev/sda";
    boot.kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
    boot.initrd.kernelModules = [ "virtio_scsi" ];
    boot.kernelModules = [ "virtio_pci" "virtio_net" ];

}

```
Run
```
nixos-rebuild build -I nixos-config="./configuration.nix"
du -sch $(nix-store -qR ./result) | sort -h
```
And see the second largest dependency is perl:
```
...
56M     /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0
70M     /nix/store/cs0lixjvndy2z4gby1nvmnzdd4jkmi02-linux-4.14.81
597M    total
```
```
[ac@black:~/src/minimal-nixos]$ nix why-depends ./result /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0
/nix/store/zazd30c454axi23z00qr5q7y3rvzzvvd-nixos-system-nixos-18.09pre-git
╚═══activate: …ll -m 0755 -d /home../nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w \.  -I/…
    => /nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0
```
Looking further, the two uses of perl are

/nix/store/1hkp2n6hz3ybf2rvkjkwrzgbjkrrakzl-update-users-groups.pl
and /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl .

So a few hundred lines of perl are taking up 10 percent of the base install.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51198

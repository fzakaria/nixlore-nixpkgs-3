From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong permissions for /nix/var/nix/profiles/per-user with Nix 2.0
Date: Wed, 04 Apr 2018 08:46:58 +0000
Message-ID: <38421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38421
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`/nix/var/nix/profiles/per-user` doesn't have the right permissions on a new install with make-disk-image.nix:

![nixos-per-user](https://user-images.githubusercontent.com/4322055/38296638-36fa8b52-37f2-11e8-883c-64faa3d9bcf8.png)

This issue was previously fixed by @edolstra in 2012 with 4d07f159a100f586d649eebb1f10d9a708b2ba10. Those lines (in altered form) were removed by 0f5d5970b28c9d85e7166f85ecfa3f86064d3f25.

### Steps to reproduce

**default.nix**
```nix
{ config, pkgs, lib, ... }: {
  fileSystems."/".device = "/dev/disk/by-label/nixos";
  boot.loader.grub.device = "/dev/sda";

  boot.growPartition = true;

  system.build.export = import <nixpkgs/nixos/lib/make-disk-image.nix> {
    inherit pkgs lib config;
    diskSize = 3000;

    format = "qcow2-compressed";
  };

  users.mutableUsers = false;
  users.extraUsers.guest = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" ];

    initialPassword = "foobar";

    packages = [ pkgs.hello ];
  };

  system.stateVersion = "18.03";
}
```
Build with
```sh
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/a88ad6c6795a443deeb5f15e28ab885a234262dc.tar.gz:nixos-config=$PWD/default.nix
nix-build '<nixpkgs/nixos>' -A config.system.build.export
```
Run with
```sh
cp result/nixos.qcow2 ./
sudo chmod a+rw ./nixos.qcow2
qemu-system-x86_64 -drive file=./nixos.qcow2 -enable-kvm
```
## Technical details

This was encountered on nixos-18.03 and master, but not with nixos-17.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38421

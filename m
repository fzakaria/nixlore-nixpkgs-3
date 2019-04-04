From: "laalf" <laalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cached LVM partition cannot boot
Date: Thu, 04 Apr 2019 19:47:58 +0000
Message-ID: <58984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58984
X-GitHub-Login: laalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you cache a LVM+LUKS partition NixOS will not boot if you use conventional options. 


### Steps to reproduce
  wipefs -a /dev/sdb
  wipefs -a /dev/sdc
  
  echo -n "your_password" | cryptsetup luksFormat /dev/sdb - #my hdd
  echo -n "your_password" | cryptsetup luksOpen /dev/sdb mass -
  echo -n "your_password" | cryptsetup luksFormat /dev/sdc - #my ssd, for cache
  echo -n "your_password" | cryptsetup luksOpen /dev/sdc cache -
  
  pvcreate /dev/mapper/mass
  vgcreate vg0 /dev/mapper/mass
  lvcreate -l 100%pvs -n datalv vg0 /dev/mapper/mass
  
  pvcreate /dev/mapper/cache
  vgextend vg0 /dev/mapper/cache
  lvcreate --type cache-pool -l 100%pvs -n cache vg0 /dev/mapper/cache
  lvconvert --type cache --cachepool vg0/cache vg0/datalv
  
  pvscan
  vgscan
  lvscan
  vgchange -ay
  mkfs.ext4 /dev/mapper/vg0-datalv
  mkdir -p /somewhere
  mount /dev/mapper/vg0-datalv /somewhere


###If you run nixos-generate-config now, it will create the filesystems."/somewhere" entry in hardware-configuration.nix. This will not boot since it cannot mount it, even if 
 boot.initrd.luks.devices = [
      {
        name = "root";
        device = "/dev/disk/by-uuid/a24d974c-6281-49f9-9b4b-9bba76808813"; #/dev/sda2
        preLVM = true;
        allowDiscards = true;
      }
      { 
        name = "somewhere";
        device = "/dev/disk/by-uuid/3ee0caa8-eb7f-4354-ad41-97a5930373d9"; #/dev/sdb, mass
        preLVM = true;
      }
      {
        name = "cache";
        device = "/dev/disk/by-uuid/b7799a8f-f7e4-4d9f-9dac-c73d2fd00012"; #/dev/sdc, cache
        preLVM = true;
      }
    ];
### is configured correctly. At the moment i use a systemd-service to mount my mass storage which looks like this:
services.systemd.services.videomount = { 
    enable = true;
    description = "Mounts mass";
    serviceConfig = {
      ExecStartPre = "${pkgs.lvm2}/bin/pvscan ; ${pkgs.lvm2}/bin/vgscan ; ${pkgs.lvm2}/bin/lvscan ; ${pkgs.lvm2}/bin/vgchange -ay";
      ExecStart = "${pkgs.utillinux}/bin/mount /dev/mapper/vg0-datalv /somewhere";
    };
    wantedBy = [ "multi-user.target" ];
  };


This is rather dirty and i would like to avoid that.
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.09pre173349.07b42ccf2de (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(lars): `"nixos-18.09-18.09.2327.37694c8cc0e, nixpkgs-19.09pre171945.b36dc66bfea"`
 - channels(root): `"nixos-19.09pre173349.07b42ccf2de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58984

From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS system: non-ZFS filesystems not mounting
Date: Thu, 23 Apr 2020 16:51:44 +0000
Message-ID: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a ZFS system with the following `hardware-configuration.nix`:
```
{ config, lib, pkgs, ... }:

{
  imports =
    [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "rpool";
      fsType = "zfs";
    };

  fileSystems."/data2" =
    { device = "/dev/disk/by-uuid/9b4b60a5-b642-4b97-90c4-72282ed5dfa2";
      fsType = "btrfs";
    };

  swapDevices = [ ];

  nix.maxJobs = lib.mkDefault 4;
}
```
The ZFS part works fine, however the additional btrfs partition never gets mounted under `/data2`.  I can manually mount it using the `device` path above... the fs is indeed valid and working.

This particular system used to have a BTRFS root instead of ZFS root, and I could have sworn `/data2` worked at that time.  Could the presence of ZFS be causing other filesystems to not mount?

I have this issue under 19.03, 19.09, and 20.03.  I do not see `data2.mount` anywhere in `systemctl` output or in `/etc/systemd/`.  However when I do `nixos-rebuild` I see `data2.mount` make a brief appearance:
```
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount
restarting the following units: polkit.service, sshd.service, systemd-journald.service
starting the following units: audit.service, backup.timer, kmod-static-nodes.service, network-local-commands.service, network-setup.service
, nix-daemon.socket, nscd.service, plex.service, rngd.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.serv
ice, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-
udevd-kernel.socket, udisks2.service, upower.service, zfs-mount.service, zfs-share.service, zfs-zed.service
the following new units were started: NetworkManager-dispatcher.service, NetworkManager-wait-online.service, NetworkManager.service, backup
.service, **data2.mount**, resolvconf.service, sys-devices-virtual-misc-tun.device, sys-module-tun.device, systemd-binfmt.service, systemd-core
dump.socket, systemd-hostnamed.service, zpool-trim.timer
warning: error(s) occurred while switching to the new configuration
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.77, NixOS, 19.03.173575.0e0ee084d6d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85875

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS umount errors during shutdown
Date: Mon, 05 Feb 2018 09:53:01 +0000
Message-ID: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

I'm trying to use separate mountpoints for MySQL in nixos, like this:

```
/ = ztank/nixos/root1
/nix = ztank/nixos/nix
/tmp = ztank/nixos/tmp
/var/tmp = ztank/nixos/tmp_var
/home/user = ztank/home/user
/var/lib/mysql = ztank/data/mysql
/var/lib/mysql/ibdata = ztank/data/mysql/ibdata
/var/lib/mysql/iblogs = ztank/data/mysql/iblogs
```

As result, I observe the following errors during system shutdown:
```
Feb 05 12:09:39 nixos-vmware systemd[1]: ^[[0;1;39mvar-lib-mysql-iblogs.mount: Mount process exited, code=exited status=32
Feb 05 12:09:39 nixos-vmware systemd[1]: Failed unmounting /var/lib/mysql/iblogs.
Feb 05 12:09:39 nixos-vmware systemd[1]: ^[[0;1;39mrun-user-1000.mount: Mount process exited, code=exited status=32
Feb 05 12:09:39 nixos-vmware systemd[1]: Failed unmounting /run/user/1000.
Feb 05 12:09:40 nixos-vmware systemd[1]: ^[[0;1;39mvar-lib-mysql.mount: Mount process exited, code=exited status=32
Feb 05 12:09:40 nixos-vmware systemd[1]: Failed unmounting /var/lib/mysql.
```
Filesystem mount options in hardware-configuration.nix:
```
  fileSystems."/" = {
    device = "ztank/nixos/root1";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/4046e960-93b6-4f13-a5d5-70ae52932573";
    fsType = "ext3";
    options = [ "relatime" ];
  };

  fileSystems."/nix" = {
    device = "ztank/nixos/nix";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/etc/nixos" = {
    device = "ztank/nixos/cfg";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/tmp" = {
    device = "ztank/nixos/tmp";
    fsType = "zfs";
    options = [ "nosuid" "nodev" "noatime" ];
  };

  fileSystems."/var/tmp" = {
    device = "ztank/nixos/tmp_var";
    fsType = "zfs";
    options = [ "nosuid" "nodev" "noatime" "noexec" ];
  };

  fileSystems."/home/user" = {
    device = "ztank/home/user";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/root" = {
    device = "ztank/home/root";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/var/lib/mysql" = {
    device = "ztank/data/mysql";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/var/lib/mysql/ibdata" = {
    device = "ztank/data/mysql/ibdata";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };

  fileSystems."/var/lib/mysql/iblogs" = {
    device = "ztank/data/mysql/iblogs";
    fsType = "zfs";
    options = [ "relatime" "xattr" "posixacl" ];
  };
```
I also tried the following:
```
zfs set mountpoint=/var/lib/mysql /var/lib/mysql
zfs set mountpoint=/var/lib/mysql/ibdata ztank/data/mysql/ibdata
zfs set mountpoint=/var/lib/mysql/iblogs ztank/data/mysql/iblogs
```

But it did not help. Unmounting is done by systemd, and the same errors occur.

Method, recommended in the following comment, does not help either:  https://github.com/NixOS/nixpkgs/issues/21928#issuecomment-274155848

How can I ensure that unmounting of filesystems is done correctly? Where/how can I configure systemd to wait for full stop of MySQL before unmounting ZFS file systems?

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03pre126729.2e4aded3669 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre126729.2e4aded3669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34616

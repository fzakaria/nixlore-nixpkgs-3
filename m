From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zfs-mount.service` doesn't have the correct dependencies
Date: Mon, 16 Jan 2017 14:12:51 +0000
Message-ID: <21929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21929
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[zfs-mount.service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/zfs.nix#L340) doesn't have any ordering information except for `after = systemd-modules-load.service`. This means it's entirely possible for the system to reach `local-fs.target` while most of its filesystems are still unmounted.

This is easy to work around; just add to configuration.nix:

    systemd.services.zfs-mount.wantedBy = ["local-fs.target"];
    systemd.services.zfs-mount.requires = ["zfs-import.target"];

but this should probably be part of `filesystems/zfs.nix`.

## Technical details

* System: NixOS 16.09
* Nix version: 1.11.4
* Nixpkgs version: 16.09.1465.fd1dbe5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21929

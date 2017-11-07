From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add zfs-import.target for all zfs mounts in fileSystems
Date: Tue, 07 Nov 2017 09:05:37 +0000
Message-ID: <31350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/zfsonlinux/zfs/commit/5c2552c56456191e8038efe25ed66270c3f1501a added a new target to avoid race conditions between "legacy" mounts from `/etc/fstab` and zfs own mount mechanism.
We should add this option to all entries in `fileSystems` of `fsType` equal to zfs. This would also make it possible to mix zfs native mounts and other non-zfs filesystems on top in a limited way, if the users add this target manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31350

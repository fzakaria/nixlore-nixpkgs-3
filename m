From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Booting off ZFS doesn't work as intended, as mount.zfs disallows legacy mounts
Date: Thu, 17 Sep 2015 22:26:29 +0000
Message-ID: <9904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9904
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects at least NixOS 15.09.343.1b83abb.

`stage-1-init.sh` builds an fstab on the fly and then calls `mount` on all entries, effectively trying to override a ZFS dataset's `mountpoint` property, which is not allowed unless it's set to `legacy`.

This makes the `mount` fail, leading to a system that's not bootable without using `boot.shell_on_fail` to manually mount the root dataset to /mnt-root/.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9904

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS: Should use zfs-mount-generator instead of udev
Date: Mon, 06 Apr 2020 07:31:59 +0000
Message-ID: <84447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently we are using udev: https://github.com/NixOS/nixpkgs/blob/e41a9d21c1c121d41a6b29e0f9e1027f84b87f60/nixos/modules/tasks/filesystems/zfs.nix#L482 on boot to wait for devices to appear.
This comes with its own set of problems: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-601991446

Instead we should adapt the [zfs-mount-generator](https://manpages.debian.org/unstable/zfsutils-linux/zfs-mount-generator.8.en.html) that was added to ZFS. This makes all filesystems we are waiting for explicit and teaches systemd about all mountpoints of zfs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84447

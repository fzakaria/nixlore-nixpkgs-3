From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/install-grub: Read correct mountpoints
Date: Thu, 04 Sep 2014 01:29:16 +0000
Message-ID: <3961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3961
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, install-grub uses `df -T` to determine which mount point refers to the given file. The problem is that df reads from /proc/mounts, which includes mount points from outside the nixos-install chroot. Therefore, the install-grub procedure will fail during a nixos-install on the livecd since it will incorrectly determine that /nix/store is mounted on a unionfs.

To remedy this behavior, we check /proc/self/mountinfo which is a sanitized listing for the current environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3961
base-commit: 7f5bc1018670f2b2389b106408308af1cdb7b96d

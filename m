From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: Incorrect file system settings when using btrfs subvolumes
Date: Wed, 02 Jan 2019 06:30:26 +0000
Message-ID: <53177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53177
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m trying to install NixOS 18.09 from a rescue system running Debian 9 with the Linux kernel updated to 4.19.4. The rescue system comes with version 4.7.3 of `btrfs-progs`. I’m following the instructions from Subsubsection 2.5.4 of the NixOS 18.09 manual.

I’ve mounted several subvolumes from a single btrfs partition. The problem is that `nixos-generate-config` generates incorrect file system settings for the subvolumes:

 1. It sets `device` to the actual devices (like `/dev/sda1`) instead of the UUID-based symlinks, making the settings vulnerable to device name changes.

 2. It sets `subvol` erroneously to the mount points of the subvolumes instead of the subvolumes (the values of the `subvol` mount option).

No such errors occur when just the full btrfs partition is mounted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53177

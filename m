From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Instructions on ZFS fail on NixOS unstable
Date: Wed, 23 Jan 2019 23:56:06 +0000
Message-ID: <54521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54521
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I created a zpool with: `sudo zpool create -f data raidz2 /dev/disk/by-id/ata-TOSHIBA*` and subsequently followed the instructions at `https://nixos.wiki/wiki/NixOS_on_ZFS`.

### Steps to reproduce
`mount -t zfs <pool>/<fs> <mountpoint>` fails. Instead, I restored the normal non-legacy mountpoint used `boot.zfs.extraPools = ["data"];` in `configuration.nix`, and this worked.

Perhaps wiki should be updated to this latter approach as the former is no longer working?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54521

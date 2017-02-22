From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: an f2fs root file system needs crc32 kernel module in initrd
Date: Wed, 22 Feb 2017 23:45:13 +0000
Message-ID: <23093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23093
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you use f2fs for your root filesystem and f2fs.fsck runs at startup, it needs the crc32 kernel module to be present in the initrd system, otherwise it fails and makes the system unbootable. Thankfully the nixos generations saved me from having to reinstall!

I fixed it by adding
```
  boot.initrd.kernelModules = [ "crc32" ];
```
to my nixos configuration.

I believe this is the file that needs fixing:
https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/tasks/filesystems/f2fs.nix

### Steps to reproduce

1. Use  fs2fs as your root partition.
2. Reboot enough times so that fsck runs

## Technical details

ryantm@laptop2 ~ (master)$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1694.019dcc3"
ryantm@laptop2 ~ (master)$ nixos-version
17.03pre101636.183eeb3 (Gorilla)
ryantm@laptop2 ~ (master)$ nix-env --version
nix-env (Nix) 1.11.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23093

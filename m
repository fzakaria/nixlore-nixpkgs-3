From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 17.09.2253.559ebb7ed02 image, both minimal and graphical, fail installation with: `changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system`
Date: Fri, 01 Dec 2017 21:02:25 +0000
Message-ID: <32242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32242
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current iso cannot complete a `nixos-install`.

The issue has been reported by a [couple users on IRC](https://botbot.me/freenode/nixos/msg/94159173/), and I was able to reproduce easily.

Known problematic isos:

 * https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2253.559ebb7ed02/nixos-graphical-17.09.2253.559ebb7ed02-x86_64-linux.iso
 * https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2253.559ebb7ed02/nixos-minimal-17.09.2253.559ebb7ed02-x86_64-linux.iso

```
nixos-install
[installation noise]
error: changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system
# echo $?
1
```

### Steps to reproduce

 * Boot the image (VirtualBox is fine).
 * Create a partition (I did dos/mbr, full disk one parttion)
 * `mkfs.ext4 -L nixos /dev/sda1` as in the manual
 * Mount it at /mnt as in the manual
 * nixos-generate-config --root /mnt as in the manual
 * *edited the config for grub mbr boot, but this might not be necessary*
 * `nixos-install`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

> *This was manually transcribed, sorry if there are typos*

```
 - system: x86_64-linux
 - host os: Linux 4.9.65, NixOS, 17.09.2253.559ebb7ed02 (Hummingbird)
 - multi-user?: no
 - sandbox: yes
 - version: nix-env (Nix) 1.11.15
 - channels(root): nixos-17.09.2253.559ebb7ed02
 - nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

## Workaround

Use these (known working isos):

 * https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2075.ac35504065/nixos-minimal-17.09.2075.ac35504065-x86_64-linux.iso
 * https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2075.ac35504065/nixos-graphical-17.09.2075.ac35504065-x86_64-linux.iso

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32242

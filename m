From: "CosmicToast" <CosmicToast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXD should have more tools in its path
Date: Thu, 02 Nov 2017 02:34:31 +0000
Message-ID: <31117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31117
X-GitHub-Login: CosmicToast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
lxd supports multiple storage backends, but most of them are unusable.


### Steps to reproduce
1. Set `virtualisation.lxd.enable = true;`
2. Add your user to the `lxd` group (or perform the rest of the steps as root).
3. Try to initialize a storage backend (e.g using `lxd init`) that isn't marked on the list below.


## Technical details
Nix's lxd storage backend support matrix:
- [x] Directory (see note 1)
- [x] Btrfs (see note 1)
- [x] Zfs (missing path)
- [ ] LVM Thin Volumes (missing path)
- [ ] Raw LVM (untested, but seems to not be present in lxd.nix)
- [ ] Ceph (untested, but seems to not be present in lxd.nix)

Note 1: LXD does somewhat work with the directory and btrfs backends, but any and all created containers insist that `/var/lib/lxc/rootfs` must exist.
It doesn't actually get used. This is almost certainly a bug, and is mentioned in #25280.

## Potential solutions
- LVM2 and thin-provisioning tools should almost definitely be enabled unconditionally, as per the [TODO](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/lxd.nix#L47).
- Zfs and Btrfs support may potentially be autodetected based on `boot.supportedFilesystems`.
- Ceph is sufficiently uncommon that it may be an explicitly-enabled option.

Alternatively, we can have something ala `boot.supportedFilesystems` under, say, `virtualisation.lxd.storageBackends`.


I'm going to be busy working for a bit, and am still somewhat unfamiliar with the nix expression language, but I'll take a look at making a (basic, to be expanded upon) patch once I have time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31117

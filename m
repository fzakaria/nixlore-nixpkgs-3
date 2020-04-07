From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-boxes: unable to use ISO installation media
Date: Tue, 07 Apr 2020 17:45:50 +0000
Message-ID: <84637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84637
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As per the title.

**To Reproduce**

Steps to reproduce the behavior:
1. Try to install Fedora 31 / Windows 10 in a fresh VM via gnome-boxes.

**Expected behavior**

Installation is successful and the VM is usable.

**Screenshots**

N/A

**Additional context**

Initially the installation aborts with `'startupPolicy' is only valid for 'file' type volume`. This appears to be an upstream `libvirt` issue - https://gitlab.gnome.org/GNOME/gnome-boxes/-/issues/481
Fixing the above starting the VM aborts with `Unable to find any firmware to satisfy 'bios'`. This appears to be an upstream `gnome-boxes` issue - https://gitlab.gnome.org/GNOME/gnome-boxes/issues/488
Applying the `libvirt` patch from Fedora and using `gnome-boxes` 3.36.2 mitigates both issue and allows the installation and subsequent booting of the VM to succeed.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(pbogdan): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

nixpkgs revision 39247f8d04c04b3ee629a1f85aeedd582bf41cac

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84637

From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS generates incorrect GRUB entries if / is on a btrfs subvolume
Date: Thu, 06 Feb 2014 22:02:25 +0000
Message-ID: <1696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1696
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I currently have a NixOS system where `/` is on a btrfs subvolume, and when it is booted with GRUB, GRUB [intentionally](http://savannah.gnu.org/bugs/?41449) always uses the real root of the btrfs filesystem. That means, assuming that my `/` is on a subvolume named `$subvol`, `/` of my NixOS system is actually `/$subvol` from GRUB's point of view. However, NixOS currently generates incorrect GRUB entries of the form:
```
linux /nix/store/<...>/bzImage systemConfig=/nix/store/<...> init=/nix/store/<...>/init loglevel=4
initrd /nix/store/<...>/initrd
```
, whereas it should actually be:
```
linux ${subvol}/nix/store/<...>/bzImage systemConfig=/nix/store/<...> init=/nix/store/<...>/init loglevel=4
initrd ${subvol}/nix/store/<...>/initrd
```
The included resources (fonts and background images) also need to have their paths modified so that they are relative to btrfs root as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1696

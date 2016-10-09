From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub bootloader: add forceInstall option
Date: Sun, 09 Oct 2016 04:13:47 +0000
Message-ID: <19379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19379
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently NixOS can't be installed on a partitionless disk, because grub-install will fail. GRUB recommends against installing on a paritionless disk because it can be unstable, but it will allow the installation if the '--force' option is used.

Even though the partitionless installation isn't recommended it makes sense in some situations. In particular Linode uses partitionless disks for most of its tools. When using GRUB on Linode's platform the bootloader is run on the host machine instead of the VM and the only thing that is used is the grub.cfg file. This is the main motivation for the change as I am attempting to make NixOS work better on Linode's platform

In general I think more options for NixOS is better, even if they may be potentially dangerous. As long as the user is fully informed how dangerous these options are. 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Using the --force option on GRUB isn't recommended, but there are very
specific instances where it makes sense. One example is installing on a
partitionless disk.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19379
base-commit: 0914796d46debb90c3732242fc7efc604d8d2fdd

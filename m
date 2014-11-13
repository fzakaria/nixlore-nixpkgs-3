From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow booting nixos from a subdirectory of the root device
Date: Thu, 13 Nov 2014 09:51:47 +0000
Message-ID: <4972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4972
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a move of a pull request #3143 that stopped being a pull request and became a feature request. Implementation will probably use systemd in initrd.

Original attempt to implement was by @lethalman 

> Assuming we are installing nixos under /nixos, we mount --rbind /nixos /mnt and do the usual installation.
> Then in the configuration.nix:
> 
> ```
>    boot.loader.grub.doInstall = false;
> ```
> 
> ```
>    fileSystems."/mnt/root" =
>      { device = "/dev/foo";
>        fsType = "bar";
>        neededForBoot = true;
>      };
> ```
> 
> ```
>    fileSystems."/" =
>      { device = "/mnt/root/nixos";
>        fsType = "none";
>        options = "bind";
>      };
> ```
> 
> Finally add a menu entry to the existing grub loader of your device with something like: configfile (hd0,...)/nixos/boot/grub/grub.cfg.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4972

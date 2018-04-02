From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot customization for DSDT patch
Date: Mon, 02 Apr 2018 19:55:35 +0000
Message-ID: <38352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38352
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm setting up NixOS on a new Thinkpad X1 Yoga and trying to get all the machine-specific tweaks translated into Nix-ese. One particularly gnarly hack required is the [installation of a custom DSDT table](https://delta-xi.net/#056) to enable suspend-to-RAM.

It looks like I need to add a *second* initrd line to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L32 before the kernel initrd. (See https://wiki.archlinux.org/index.php/DSDT#Using_a_CPIO_archive .) However, I don't see a hook to customize that short of submitting a patch. Patching something that low-level for myself is one thing, but inserting a hook for everyone seems beyond my abilities :)

I guess this is a feature-request for the ability to customize the config file generated when the bootloader is installed, but also more generally a support request to see if there's another way to do it.

## Technical details
 system: `"x86_64-linux"`                                                                            
 - host os: `Linux 4.9.86, NixOS, 17.09.3205.12512f25e9e (Hummingbird)`                                
 - multi-user?: `yes`                                                                                  
 - sandbox: `no`                                                                                       
 - version: `nix-env (Nix) 1.11.16`                                                                    
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38352

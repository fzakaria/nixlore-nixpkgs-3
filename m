From: "yuriy-yarosh" <yuriy-yarosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS install-grub.pl script doesn't handle GPT bios boot partition
Date: Sun, 19 Mar 2017 17:40:30 +0000
Message-ID: <24065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24065
X-GitHub-Login: yuriy-yarosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[install-grub.pl](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl) script doesn't handle GPT bios boot partitions properly.

In case of using GPT with the bios boot partition `install-grub.pl` thinks that it's a `/boot` volume. It also uses the `/dev/disk/by-partuuid` instead of `/dev/disk/uuid` for the `search` grub command, which causes `$grubBoot->path` to be incorrect, and grub simply can't find respective the `$grubBoot` device.

So, here's what I'm [getting now](http://pastebin.com/raw/ypUKTNGt).
Drive1 with `partuuid` `786ea1be-eb0f-46d3-9938-90698c48246d` is the bios boot partition, and Drive2 is the root partition with `uuid` `27f31e25-fdc9-4b2b-bf2b-1c7ad25d47a0`.

The problem is that Drive1 with the respective `partuuid` can't be found with the `search` grub command that way. Bios boot partition simply has no `uuid` and it has no filesystem obviously.

I'm using [nixos-in-place](https://github.com/jeaye/nixos-in-place/) to replace some of my current  Arch production servers with Nixos.

I have to reinstall grub second time because `install-grub.pl` script uses `--root-directory` option instead of `--boot-directory`. `--root-directory` is obsolete and `grub-install` will not write the respective image into the bios boot partition with the `--root-directory` option. In my case, I've got Arch's grub image there already, so it should be rewritten.

I also posted this in [gitter chat room](https://gitter.im/NixOS/chat)

### Steps to reproduce
1. Partition a GPT with first bios boot partition and a second root partition, without any EFI related stuff.
2. Populate with default config via `nixos-generate-config`.
3. Set the respective boot.loader.grub.device, boot.loader.grub.storePath and fileSystems config options.
4. Install the system with `nixos-install` script.
5. Watch the boot errors due inability to locate the respective partition. Although it doesn't prevent system from booting it's not viable behaviour for a production ready system.

## Technical details

* System: `16.09.1836.067e66a (Flounder)` minimal iso on Upstream ArchLinux `2017.03.01`
* Nix version: `nix-env (Nix) 1.11.7`
* Nixpkgs version: `16.09.1836.067e66a`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24065

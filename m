From: "kageurufu" <kageurufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Mon, 21 Aug 2017 16:46:07 +0000
Message-ID: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445
X-GitHub-Login: kageurufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

EFI bootloader systemd-boot uses efivars to save which entry is currently the default boot entry, if selected by pressing "d" on the bootloader screen.

`/boot/loader/loader.conf` also has a `default` option, which is used by the NixOS boot loader configuration. 

When LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f is set, the loader.conf flag is ignored and the wrong NixOS generation will probably be booted.

By deleting this entry, normal behavior resumes. /sys/firmware/efi/efivars/ are all set immutable on mount (`chattr +i`) and must be `chattr -i` before being deleted or changed from within the host OS

A few potential fixes I've thought of:

* Define a `/boot/loader/entries/nixos-latest.conf` which will always be updated to the latest generation.
  * This option plays best with dual boot systems, allowing you to set nixos-latest as the default, or selecting it when desired instead of needing to pick the last generation
* If LoaderEntryDefault is defined, `chattr -i`, set it's value to the current generation, and `chattr +i`

### Steps to reproduce

* Install NixOS on an UEFI system using systemd-boot. 
* On the bootloader, press "d" on any entry to mark it as default
* Subsequent reboots will boot this previously selected entry, regardless of future generations and changes to loader.conf

## Technical details

* System: 17.03.1700.51a83266d1 (Gorilla)
* Nix version: 1.11.13
* Nixpkgs version: 17.03.1700.51a83266d1
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28445

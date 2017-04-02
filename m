From: "ntruessel" <ntruessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Roccat Ryos Keyboard not Working During Early Boot
Date: Sun, 02 Apr 2017 08:52:36 +0000
Message-ID: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557
X-GitHub-Login: ntruessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to enter the decryption key during early boot, my USB keyboard (Roccat Ryos MK Pro) is not working. Hence I am unable to enter the decryption key. Using a Logitech K120 Keyboard works fine, so this issue seems to be hardware related.

### Steps to reproduce
1. Boot NixOS install image (EFI).
2. Partition drive 
  * EFI EF00 (200MiB)
  * crypt container 8E00 *
3. Create LUKS Container
4. Open LUKS Container
5. Setup LVM
  * swap 4G
  * root *
6. Format disks
7. Mount on `/mnt`
8. `nixos-generate-config --root /mnt`
9. Edit config (add section for `boot.initrd.luks.devices`)
10. `nixos-install`
11. Reboot.
12. Try to enter key with Roccat keyboard --> not working
13. Try to enter key with Logitech K120 --> working fine and booting
14. Both keyboards work in login screen.


## Technical details

* System: `17.03.873.0c041520c3 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `"17.03.873.0c041520c3"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24557

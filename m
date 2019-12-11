From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] installer/cd-dvd/iso-image: avoid leaking build timestamps
Date: Wed, 11 Dec 2019 08:15:58 +0000
Message-ID: <75484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75484
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When 'grafting' '/nix/store/<hash>-loopback.cfg' from disk onto
'/boot/grub/loopback.cfg' on the iso, the parent 'grub' directory does not
exist yet. In this case it is automatically created and inherits its
attributes, including timestamp, from /nix/store.

This is correct/expected/intentional behavior of xorriso, but has the
undesired result of leaking the timestamps of /nix/store into the iso. For
this reason we put the loopback.cfg in a
'/nix/store/<hash>-loopback.cfg/grub/loopback.cfg' instead, so it will inherit
the attributes from the correctly-timestamped
'/nix/store/<hash>-loopback.cfg/grub' directory.

For the same reason we move '/EFI/boot/efi-background.png' down in the list
so it is grafted after its parent '/EFI/boot' directory is created with
the correct timestamp.

###### Motivation for this change

Making the installations ISO's bit-by-bit deterministic/reproducible for easier (security) checking, fixes #74944

###### Things done

Tested that together with #74174 `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux --check` now succeeds

###### Notify maintainers

cc @bjornfor @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75484
base-commit: 9c159ecf58cd3097287a3a604de3e46cfadfe9c1

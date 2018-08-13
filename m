From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling plymouth hides ZFS password prompt
Date: Mon, 13 Aug 2018 04:05:11 +0000
Message-ID: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enabling the `boot.plymouth.enable` option on a system with a ZFS root with encryption enabled will cause the password prompt to be hidden at boot. You can still blindly type the password in, but this is not obvious.

## Technical details

We do have [something for LUKS](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/plymouth.nix#L139), but it seems ZFS prompts at a different time in the lifecycle.

As an aside, plymouth does have an option for prompting for a password graphically. It'd be neat if we could use this for encrypted file systems. Then we could hide *all* text output and just show the splash.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44965

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder fails when fwupd is present
Date: Sun, 16 Jun 2019 11:11:00 +0000
Message-ID: <47640.c502442614@nixpkgs.nixlore.dev>
In-Reply-To: <47640@nixpkgs.nixlore.dev>
References: <47640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47640#issuecomment-502442614
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's a good workaround if one has already run fwupdmgr update && nixos-rebuild switch?

With clever's help on IRC, I managed to recover my system with these steps:

* Create an install medium
* Mount the system on `/mnt` and its boot partition on `/mnt/boot`
* Enter the system via `nixos-enter --root=/mnt`
* (Re)move `/boot/EFI/nixos/fw`
* `NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot`
* Reboot

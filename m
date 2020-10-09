From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to set GRUB keyboard layout
Date: Fri, 09 Oct 2020 12:53:08 +0000
Message-ID: <41247.c706163042@nixpkgs.nixlore.dev>
In-Reply-To: <41247@nixpkgs.nixlore.dev>
References: <41247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41247#issuecomment-706163042
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an implementation: https://github.com/mdevlamynck/nixpkgs/tree/grub-use-xkb-config

It's not a good solution yet since it doesn't affect early grub (before it can read it's config in /boot) so it won't work when typing the password to access an encrypted /boot.

The issue is that `grub-install` used by nixos doesn't provide a way to give extra config to build the `core.img` embedded in the mbr / uefi. We could call directly the underlying command such as `grub-mkimage` and `grub-bios-setup` but that would mean reimplementing the whole detection and autoconfiguration that `grub-install` does for us.

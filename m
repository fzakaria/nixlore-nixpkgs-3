From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Sun, 06 Jan 2019 13:44:10 +0000
Message-ID: <42127.c451742704@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-451742704
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could potentially write an efi application that does extra verification on the grub.cfg and on the initrd, separately from the kernel itself. 

@ElvishJerricco This configuration doesn't use grub, but rather just systemd-bootx64.efi, which nixos fetches and builds using https://github.com/NixOS/systemd/ but otherwise your point stands. Since systemd is already forked, it wouldn't be too much work to do this.

OTOH, grub looks like it does this already, see https://ruderich.org/simon/notes/secure-boot-with-grub-and-signed-linux-and-initrd (although I haven't tried this), so it might be better just to alter the grub bootloader configuration in nixpkgs to support secureboot, rather than trying to hack systemd-boot.

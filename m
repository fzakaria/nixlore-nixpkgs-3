From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 13:01:52 +0000
Message-ID: <18625.c247768211@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247768211
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I was referring to NixOS functionality. Basically, at line https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/grub.nix#L478 NixOS is spawning `install-grub.pl` for as many times as your mirroredBoots.

`install-grub.pl` is then clever enough with the given input to do the EFI installation on each partition. This, of course, presumes that you have them already mounted on your system.

If you follow my initial example, then `NixOS-boot1`, `NixOS-boot2` and `NixOS-boot3` are shown in `efibootmgr`. I wouldn't characterize it as a copy, nor clone, one should be aware which disk is booting the system to identify failures.

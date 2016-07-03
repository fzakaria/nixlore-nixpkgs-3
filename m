From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub + efi broken
Date: Sun, 03 Jul 2016 16:44:04 +0000
Message-ID: <16374.c230162613@nixpkgs.nixlore.dev>
In-Reply-To: <16374@nixpkgs.nixlore.dev>
References: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374#issuecomment-230162613
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed when testing my own laptop a few weeks ago that when disabling gummiboot/grub, the efi boot stubs don't get removed automatically. There are scripts that get called to install the boot loaders but there aren't any that remove said loaders. If you delete/disable/rename /boot/EFI/gummiboot grub or change the EFI boot settings in bios or via efibootmgr, you'll get grub back.

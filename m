From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard stopped working in init ramdisk
Date: Mon, 23 Dec 2013 19:05:23 +0000
Message-ID: <1405.c31137555@nixpkgs.nixlore.dev>
In-Reply-To: <1405@nixpkgs.nixlore.dev>
References: <1405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1405#issuecomment-31137555
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 23, 2013 at 10:34:29AM -0800, Peter Simons wrote:

> I have hid_generic in my module list already because I need hid_microsoft for my keyboard, too:
> 
> ```
> # nixos-option boot.initrd.kernelModules
> [ "xhci_hcd" "ehci_pci" "ahci" "hid_microsoft" "dm_mod" ]
> 
> # nixos-option boot.initrd.availableKernelModules
> [ "md_mod" "raid0" "raid1" "raid456" "ext2" "ext3" "ext4" "dm_mod"
> "dm_crypt" "cryptd" "aes" "aes_generic" "blowfish" "twofish"
> "serpent" "cbc" "xts" "lrw" "sha1" "sha256" "sha512" "aes_x86_64"
> "ahci" "sata_nv" "sata_via" "sata_sis" "sata_uli" "ata_piix"
> "pata_marvell" "sd_mod" "sr_mod" "ide_cd" "ide_disk" "ide_generic"
> "uhci_hcd" "ehci_hcd" "ehci_pci" "ohci_hcd" "xhci_hcd" "usbhid"
> "hid_generic" "unix" "pcips2" "xtkbd" "scsi_wait_scan" ]
> ```
> 
> I know for sure that the systems still works with Nixpkgs version 9131b45db45c2a2807f92a52f6cb23ea59c22578. At some point after that, it broke for me.

It needs 'atkbd'. It also broke for me. I committed that today at the office,
but it seems I forgot to push it. :)

I simply replaced xtkbd to atkbd in kernel.nix.  I can't believe anyone uses an
XT keyboard with NixOS! :)

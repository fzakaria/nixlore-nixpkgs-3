From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel in nixos-19.03 doesn't find luks volume
Date: Wed, 17 Jul 2019 21:55:40 +0000
Message-ID: <60305.c512583649@nixpkgs.nixlore.dev>
In-Reply-To: <60305@nixpkgs.nixlore.dev>
References: <60305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60305#issuecomment-512583649
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I have `nvme` in my current (pinned) kernel. I can't be sure about the one that doesn't boot, though. Should I add it manually and test?
```
nix-repl> config.boot.initrd.availableKernelModules
[ "xhci_pci" "nvme" "usb_storage" "usbhid" "sd_mod" "md_mod" "raid0" "raid1" "raid10" "raid456" "ext2" "ext4" "dm_mod" "dm_crypt" "cryptd" "input_leds" "aes" "aes_generic" "blowfish" "twofish" "serpent" "cbc" "xts" "lrw" "sha1" "sha256" "sha512" "af_alg" "algif_skcipher" "aes_x86_64" "ecb" "ahci" "sata_nv" "sata_via" "sata_sis" "sata_uli" "ata_piix" "pata_marvell" "sd_mod" "sr_mod" "mmc_block" "uhci_hcd" "ehci_hcd" "ehci_pci" "ohci_hcd" "ohci_pci" "xhci_hcd" "xhci_pci" "usbhid" "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat" "hid_logitech_hidpp" "hid_logitech_dj" "pcips2" "atkbd" "i8042" "rtc_cmos" ]
```

**EDIT** loading it at boot time made no difference. :(

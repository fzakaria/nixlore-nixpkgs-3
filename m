From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel in nixos-19.03 doesn't find luks volume
Date: Wed, 17 Jul 2019 18:19:46 +0000
Message-ID: <60305.c512510688@nixpkgs.nixlore.dev>
In-Reply-To: <60305@nixpkgs.nixlore.dev>
References: <60305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60305#issuecomment-512510688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `nvme` in `boot.initrd.availableKernelModules`
or in other words, would `nixos-generate-config` result in a new
`hardware-configuration.nix` i.e. drivers are missing to load your nvme drive?
```
$ nix repl '<nixpkgs/nixos>'
nix-repl> config.boot.initrd.availableKernelModules
[ "xhci_pci" "nvme" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" "i915" "md_mod" "raid0" "raid1" "raid10" "raid456" "ext2" "ext4" "ahci" "sata_nv" "sata_via" "sata_sis" "sata_uli" "ata_piix" "pata_marvell" "sd_mod" "sr_mod" "mmc_block" "uhci_hcd" "ehci_hcd" "ehci_pci" "ohci_hcd" "ohci_pci" "xhci_hcd" "xhci_pci" "usbhid" "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat" "hid_logitech_hidpp" "hid_logitech_dj" "pcips2" "atkbd" "i8042" "rtc_cmos" ]
```
This is just a wild speculation. I don't know if driver module names have changed during the kernel upgrade. However you can check if a current installation iso with the same kernel is able to detect your nvme drive.

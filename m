From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using linuxPackages_latest (4.8) results in unbootable system (nixpkgs/master)
Date: Mon, 03 Oct 2016 22:29:41 +0000
Message-ID: <19213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19213
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I usually use `kernelPackages = pkgs.linuxPackages_latest;` (which is `4.8` right now) on my main machine (which tracks `master`). Right now (as of 38dbb8008d9103c139bc0fb3f9580acb10fd2fcf) this seems to build an unbootable system as the kernel can't load any modules in its initial ramdisk. 

Note that this doesn't happen with `linuxPackaes_4_7`.

Fortunately, modprobe already shows these issues during `nixos-rebuild`. Unfortunately, it doesn't abort even with all these `FATAL` messages:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/m905mcwlyfl7l1mnpj153kwg3p03c09a-kernel-modules-shrunk.drv
  /nix/store/5yr3xn358ky4p8ssgd8san0rk0z590vd-stage-1-init.sh.drv
  /nix/store/zgvammzlv3wf2mhnwrr5fnskiq6pgp8d-initrd.drv
  /nix/store/kfmwv49vp1jpvb727vpi4290mfj6f32d-nixos-system-moritz-x260-17.03.git.38dbb80.drv
building path(s) ‘/nix/store/d4j0b1b7xpvcii9rdnprpf8n40kaddjn-kernel-modules-shrunk’
kernel version is 4.8.0
root module: md_mod
modprobe: FATAL: Module md_mod not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: raid0
modprobe: FATAL: Module raid0 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: raid1
modprobe: FATAL: Module raid1 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: raid456
modprobe: FATAL: Module raid456 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ext2
modprobe: FATAL: Module ext2 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ext3
modprobe: FATAL: Module ext3 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ext4
modprobe: FATAL: Module ext4 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: dm_mod
modprobe: FATAL: Module dm_mod not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: dm_crypt
modprobe: FATAL: Module dm_crypt not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: cryptd
modprobe: FATAL: Module cryptd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: aes
modprobe: FATAL: Module aes not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: aes_generic
root module: blowfish
modprobe: FATAL: Module blowfish not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: twofish
modprobe: FATAL: Module twofish not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: serpent
modprobe: FATAL: Module serpent not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: cbc
modprobe: FATAL: Module cbc not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: xts
modprobe: FATAL: Module xts not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: lrw
modprobe: FATAL: Module lrw not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sha1
modprobe: FATAL: Module sha1 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sha256
modprobe: FATAL: Module sha256 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sha512
modprobe: FATAL: Module sha512 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: aes_x86_64
modprobe: FATAL: Module aes_x86_64 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sata_nv
modprobe: FATAL: Module sata_nv not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sata_via
modprobe: FATAL: Module sata_via not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sata_sis
modprobe: FATAL: Module sata_sis not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sata_uli
modprobe: FATAL: Module sata_uli not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ata_piix
modprobe: FATAL: Module ata_piix not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: pata_marvell
modprobe: FATAL: Module pata_marvell not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sd_mod
modprobe: FATAL: Module sd_mod not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: sr_mod
modprobe: FATAL: Module sr_mod not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ide_cd
modprobe: FATAL: Module ide_cd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ide_disk
modprobe: FATAL: Module ide_disk not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ide_generic
modprobe: FATAL: Module ide_generic not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: mmc_block
modprobe: FATAL: Module mmc_block not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: uhci_hcd
modprobe: FATAL: Module uhci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ehci_hcd
modprobe: FATAL: Module ehci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ehci_pci
modprobe: FATAL: Module ehci_pci not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ohci_hcd
modprobe: FATAL: Module ohci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ohci_pci
modprobe: FATAL: Module ohci_pci not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: xhci_hcd
modprobe: FATAL: Module xhci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: xhci_pci
modprobe: FATAL: Module xhci_pci not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: usbhid
modprobe: FATAL: Module usbhid not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_generic
modprobe: FATAL: Module hid_generic not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_lenovo
modprobe: FATAL: Module hid_lenovo not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_apple
modprobe: FATAL: Module hid_apple not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_logitech_dj
modprobe: FATAL: Module hid_logitech_dj not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_lenovo_tpkbd
modprobe: FATAL: Module hid_lenovo_tpkbd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: hid_roccat
modprobe: FATAL: Module hid_roccat not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: pcips2
modprobe: FATAL: Module pcips2 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: atkbd
modprobe: FATAL: Module atkbd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: i8042
modprobe: FATAL: Module i8042 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: scsi_wait_scan
modprobe: FATAL: Module scsi_wait_scan not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: rtc_cmos
modprobe: FATAL: Module rtc_cmos not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: btrfs
modprobe: FATAL: Module btrfs not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: crc32c
modprobe: FATAL: Module crc32c not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: dm_mod
modprobe: FATAL: Module dm_mod not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: aesni-intel
modprobe: FATAL: Module aesni-intel not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ata_piix
modprobe: FATAL: Module ata_piix not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: btrfs
modprobe: FATAL: Module btrfs not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ehci_hcd
modprobe: FATAL: Module ehci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ext4
modprobe: FATAL: Module ext4 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: i915
modprobe: FATAL: Module i915 not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: ohci_hcd
modprobe: FATAL: Module ohci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: usb_storage
modprobe: FATAL: Module usb_storage not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
root module: xhci_hcd
modprobe: FATAL: Module xhci_hcd not found in directory /nix/store/w0h84jcr6wnajzycx8p6c69mf7npd2ap-kernel-modules/lib/modules/4.8.0
closure:
depmod: WARNING: could not open /nix/store/d4j0b1b7xpvcii9rdnprpf8n40kaddjn-kernel-modules-shrunk/lib/modules/4.8.0/modules.order: No such file or directory
depmod: WARNING: could not open /nix/store/d4j0b1b7xpvcii9rdnprpf8n40kaddjn-kernel-modules-shrunk/lib/modules/4.8.0/modules.builtin: No such file or directory
building path(s) ‘/nix/store/59iys4rb3f01as0cajsap8vi2wiw52w8-stage-1-init.sh’
building path(s) ‘/nix/store/0klywkr87b9087srvwc5jfah663w8hpl-initrd’
35365 blocks
building path(s) ‘/nix/store/if6vvf25ybhsqnp1c10qwwpx336z91nf-nixos-system-moritz-x260-17.03.git.38dbb80’

```
### Steps to reproduce

My system is `btrfs-in-luks`, with a separate `/boot` partition. If necessary I can try to create a more minimal `configuration.nix`. 
## Technical details
- System: 17.03.git.38dbb80 with `kernelPackages = pkgs.linuxPackages_4_8;`
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03.git.38dbb80

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19213

From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-tests uefiUsb and uefiCdrom broken on master
Date: Mon, 01 Apr 2019 15:36:43 +0000
Message-ID: <58691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58691
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bisect suggest that #57559 is the cause, so I guess something is probably up with the setup of the EFI specifics. cc @Ekleog 

https://hydra.nixos.org/build/91515608
https://hydra.nixos.org/build/91515885

log:
```
running the VM test script
machine: starting vm
machine: QEMU running (pid 593)
machine: waiting for unit ‘multi-user.target’
machine: running command: systemctl --no-pager show "multi-user.target"
machine: waiting for the VM to finish booting
machine# qemu-system-x86_64: warning: hub 0 is not connected to host network
machine# .PXE-E18: Server response timeout.
machine# UEFI Interactive Shell v2.2
machine# EDK II
machine# UEFI v2.60 (EDK II, 0x00010000)
machine# Mapping table
machine#       FS0: Alias(s):CD1c1:;BLK4:
machine#           PciRoot(0x0)/Pci(0x1,0x1)/Ata(0x0)/CDROM(0x1)
machine#      BLK2: Alias(s):
machine#           PciRoot(0x0)/Pci(0x1,0x1)/Ata(0x0)
machine#      BLK3: Alias(s):
machine#           PciRoot(0x0)/Pci(0x1,0x1)/Ata(0x0)/CDROM(0x0)
machine#      BLK0: Alias(s):
machine#           PciRoot(0x0)/Pci(0x1,0x0)/Floppy(0x0)
machine#      BLK1: Alias(s):
machine#           PciRoot(0x0)/Pci(0x1,0x0)/Floppy(0x1)
machine#      BLK5: Alias(s):
machine#           PciRoot(0x0)/Pci(0x1,0x1)/Ata(0x0)/HD(2,MBR,0xC8E0E6EE,0x2244,0xA800)
machine# Press ESC in 5 seconds to skip startup.nsh or any other key to continue.Press ESC in 4 seconds to skip startup.nsh or any other key to continue.Press ESC in 3 seconds to skip startup.nsh or any other key to continue.Press ESC in 2 seconds to skip startup.nsh or any other key to continue.Press ESC in 1 seconds to skip startup.nsh or any other key to continue.
(600.00 seconds)
building of '/nix/store/91a4db50p5rsjyd2na68p5qkd70sibin-vm-test-run-boot-uefi-cdrom' timed out after 7200 seconds of silence
```

### Steps to reproduce

```
❯ nix-build nixos/release.nix -A tests.boot.uefiUsb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58691

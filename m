From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UEFI Boot Option fails to start after fresh 19.03 install
Date: Sun, 06 Oct 2019 10:31:10 +0000
Message-ID: <70518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70518
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I installed nixos with a USB live copy of NixOS 19.03 following the manual's instructions for UEFI boot.

I then rebooted and because my usb drive was next in my boot order, I came back to the usb live installer.

I ran `efibootmgr` and I saw something like:

```
Linux Boot Manager
USB UEFI...
Windows...
```

So I'm pretty sure a boot loader was installed. I remounted my boot partition to /mnt/boot and observed that /mnt/boot/EFI/systemd existed.

This may be related to #45032.

I can't try the grub solution they posted now, but will soon:

```
# Use the systemd-boot EFI boot loader.
#boot.loader.systemd-boot.enable = true;
boot.loader.grub.enable = true;
boot.loader.grub.device = "nodev";
boot.loader.grub.efiSupport = true;
boot.loader.efi.canTouchEfiVariables = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70518

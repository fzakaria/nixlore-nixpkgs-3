From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add support for booting as Xen dom0 on EFI systems
Date: Tue, 30 Apr 2019 12:59:50 +0000
Message-ID: <60485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60485
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on #12230, aims to fix #12225.

###### Progress
- [ ] Get Xen EFI binaries to build on current nixpkgs versions:
    - [ ] 4.5.x (Is it worth spending time on this, given security support ended Jan 2018...?)
    - [x] 4.8.x
    - [x] 4.10.x
- [x] Support booting NixOS as Xen dom0 under EFI for:
    - [x] grub2
    - [x] systemd-boot/gummiboot
- [x] Tested using:
    - [x] Nested virtualization within a qemu-kvm VM
    - [x] Hardware (I hope to do this within the next day or two)
- [x] Confirmed the combined EFI/BIOS grub menu entry works under both

###### Notes, Issues, Questions
- This boots Xen by having the bootloader chainload to Xen's EFI binary, which needs a `xen.cfg` file in the same directory as it, on the ESP, that contains paths to the kernel and initrd (also on the ESP) as well as the Xen and kernel command lines.
- It is apparently possible to have grub2 boot a standard xen.gz using multiboot2/module2, but I could not get this to work (the VM reboots itself part-way through Xen's boot process). I have been able to find very little documentation on this method, as well as only two examples of people using this 'in the wild', so it is possible that this code-path has bit-rotted in the couple of years since it was implemented...
- ~This basically assumes grub is only used for EFI booting on the system, not both EFI and BIOS booting -- all the Xen entries will use the Xen EFI binary if it is avaiable. I think this could be solved by using `grub_platform` within the menu entry to switch between the xen.efi and xen.gz methods?~
- ~A configuration that can boot Xen using either is still possible, using both BIOS-only grub + systemd-boot.~
- I don't much like Perl, and I'm not all that familiar with it, so the changes to `install-grub.pl` are probably due some extra scrutiny.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60485
base-commit: 8746c77a383f5c76153c7a181f3616d273acfa2a

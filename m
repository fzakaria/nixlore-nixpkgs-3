From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.03: "task ... blocked for more than" error messages and lockups with new linux kernel
Date: Mon, 26 Mar 2018 19:15:13 +0000
Message-ID: <37886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37886
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been using various 18.03 branches of nixpkgs, which updates the kernel to 4.14.  Since I've started using this, I've been getting frequent "task .... blocked for more than" error messages printed to my console, sometimes resulting in my machines becoming unusable and needing restarts.

I've also started seeing these messages in runInLinuxVM output:
```
cSeaBIOS (version rel-1.11.0-0-g63451fca13-prebuilt.qemu-project.org)


iPXE (http://ipxe.org) 00:03.0 C980 PCI2.10 PnP PMM+1FF912F0+1FEF12F0 C980



Booting from ROM...
Probing EDD (edd=off to disable)... ok
cloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/78wca20w80rr8d5klm3l0vzqdj0b5rm8-vm-run-stage2)
mkdir: created directory '/mnt'
[  246.752114] INFO: task jbd2/vda2-8:472 blocked for more than 120 seconds.
[  246.754270]       Not tainted 4.14.25 #1-NixOS
[  246.755629] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[  246.758203] INFO: task umount:482 blocked for more than 120 seconds.
[  246.760126]       Not tainted 4.14.25 #1-NixOS
[  246.761492] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[  290.136131] reboot: Power down
```

### Steps to reproduce

I don't have reliable reproduction steps, except to just try installing 18.03 and using it for a few days.  I've switched my kernel back to 4.9, and haven't seen any issues since.

## Technical details
nixpkgs from https://nixos.org/channels/nixos-18.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37886

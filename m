From: "lewisl9029" <lewisl9029@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues with NixOS 15.09 installation on a Hyper-V Generation 2 VM on Windows 10 64-Bit
Date: Wed, 16 Mar 2016 19:37:46 +0000
Message-ID: <13971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13971
X-GitHub-Login: lewisl9029
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
## Describe your issue here

This is an installation issue so the fields above weren't quite applicable.

I am trying to install NixOS 15.09 (15.09.1113.23395c4-x86_64) on a Generation 2 (UEFI-based) Hyper-V VM on Windows 10 64-bit v1511, but running into several issues. See below for details and repro steps. Happy to provide more info if needed.
### Expected result

Should successfully boot into LiveCD.
VM should be responsive to keyboard input.
### Actual result

Runs into a similar issue as described in https://github.com/NixOS/nixpkgs/issues/9899:
```
waiting for device /dev/disk/by-uuid/... to appear...
Time out waiting for device /dev/disk/by-uuid/..., trying to mount anyway.
mounting /dev/disk/by-uuid/... on /...
mount: mounting /dev/disk/by-uuid... on /mnt/root/ failed: No such file or directory

An error occurred in stage 1 of the boot process, which must mount the root filesystem on /mnt-root and then start stage 2. Press one of the following keys:

i) to launch an interactive shell
f) to start an interactive shell having pid 1 (needed if you want to start stage 2's init manually)
r) to reboot immediately
*) to ignore the error and continue
```
In addition, the VM doesn't respond to any keyboard input through the Hyper-V VM connection at this point, so I can't actually debug it through a shell either.

Neither of these issues exist when installing on a Generation 1 Hyper-V VM.
### Steps to reproduce
1. Create a Generation 2 Hyper-V VM (Not reproducible on a Generation 1 VM, but https://github.com/NixOS/nixpkgs/issues/5872 is still a problem)
2. Disable Secure Boot in VM settings
3. Mount installation ISO, boot the VM and boot into the LiveCD

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13971

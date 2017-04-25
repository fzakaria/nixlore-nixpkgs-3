From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu.conf doesn't point to UEFI
Date: Tue, 25 Apr 2017 14:03:35 +0000
Message-ID: <25209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25209
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
New VMs created libvirtd/virt-manager can't switch to the UEFI boot chain.

### Steps to reproduce
virt-manger > File > New Virtual Machine > Select Network Boot > Forward > Forward > Forward > Deselect "Enable storage" > Forward > Click "Customize configuration before install" > Finish

Observe in the "Overview" Tab, that Firmware is "BIOS" and you can't move the selection to "UEFI". 
(Click "Cancel Installation")

## Technical details
qemu.conf needs to contain an "nvram" variable, see https://github.com/libvirt/libvirt/blob/master/src/qemu/qemu.conf#L663
Adding
```
nvram = [ "${nixos.OVMF}/FV/OVMF_CODE.fd:${nixos.OVMF}/FV/OVMF_VARS.fd" ]
```
should work. I'll prepare a PR.

* System: 17.09pre106117.c90998d5cf (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09pre106117.c90998d5cf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25209

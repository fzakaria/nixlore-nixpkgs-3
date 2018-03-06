From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: dom0 boots with Linux 4.9 but not with 4.14
Date: Tue, 06 Mar 2018 23:23:50 +0000
Message-ID: <36398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36398
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use a qemu vm with xen (default version 4.5)  for testing xen. 
On current master 6b97544481160d8552e24e3ce31dfb13942712d0 , dom0 boots fine with kernel 4.9.86 (linuxPackages_4_9). 
With kernel 4.14 (current default), xen hypervisor starts but the system freezes with a black screen when booting dom0. No visible error messages, found nothing in the logs.

Edit: kernel 4.14 without xen works fine as well.

### Steps to reproduce

1. Create minimal qemu VM in virt-manager with `boot.kernelPackages = linuxPackages_4_9` and 
`virtualization.xen.enable = true;` Works fine.
2. Switch to default linux kernel 4.14 by commenting `boot.kernelPackages` line. dom0 doesn't boot anymore.

## Technical details

NixOS 18.09.git.6b97544 (x86_64)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36398

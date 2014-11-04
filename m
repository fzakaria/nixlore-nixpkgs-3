From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 04 Nov 2014 12:39:31 +0000
Message-ID: <4678.c61633605@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61633605
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem with the VM tests:

```
$ nix-build nixos/release.nix -A tests.installer.lvm.x86_64-linux
...
building /nix/store/p1j3aks20rr41xmfq05qxdn4zilfw9m4-vm-test-run-installer-lvm
running the VM test script
Formatting 'harddisk', fmt=raw size=4294967296 
machine: starting vm
machine# qemu-kvm: boot=on|off is deprecated and will be ignored. Future versions will reject this parameter. Please update your scripts.
machine: QEMU running (pid 21575)
machine: must succeed: echo hello
machine: waiting for the VM to finish booting
machine# Warning: vlan 0 is not connected to host network
machine# 
machine# ISOLINUX 6.03   Copyright (C) 1994-2014 H. Peter Anvin et al
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing machine (pid 21575)
/nix/store/p1j3aks20rr41xmfq05qxdn4zilfw9m4-vm-test-run-installer-lvm
```

Is isolinux configured to auto-boot after a few seconds?

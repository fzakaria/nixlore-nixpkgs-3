From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add predictable-interface-names.nix
Date: Mon, 29 Jan 2018 18:15:09 +0000
Message-ID: <34305.c361335853@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305#issuecomment-361335853
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to address @adisbladis 's request to change the name.
I get a strange failure when I do so:
```building path(s) ‘/nix/store/xrnzhnc8xvcspxld1rakvkbqljpqhcvk-vm-test-run-predictableInterfaceNames-predictable-with-networkd’
starting VDE switch for network 1
running the VM test script
machine: must succeed: ip link
machine: waiting for the VM to finish booting
machine: starting vm
machine# Formatting '/tmp/nix-build-vm-test-run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-machine/machine.qcow2', fmt=qcow2 size=536870912 cluster_size=65536 lazy_refcounts=6
machine# qemu-system-x86_64: -usbdevice tablet: '-usbdevice' is deprecated, please use '-device usb-...' instead
machine# qemu-system-x86_64: -monitor unix:./monitor: Failed to connect socket ./monitor: No such file or directory
error: Can't use an undefined value as a symbol reference at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 275.
Can't use an undefined value as a symbol reference at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 275.
```
This behavior depends on the name of the derivation and is deterministic (I already had encountered such behavior when I was using "true" and "false" instead of "yes" and "no").
I know nothing about perl, and I couldn't find anything meaningful and close to @adisbladis suggestion
which builds sucessfully so once again I hope someone can help :)

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager keeps store-paths as part of virtual machines configuration
Date: Sun, 10 Nov 2013 20:39:46 +0000
Message-ID: <1200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1200
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to issues like this, where the virtual machine cannot start, after having set up a virtual machine some time ago and then garbage collecting:
```
Error starting domain: Cannot check QEMU binary /nix/store/z5c2xzk9x0pj6x511w0w4gy9xl5wljxy-qemu-1.5.2-x86-only/bin/qemu-kvm: No such file or directory
```
The store-path reference is located in here:
```
$ sudo grep -rn qemu-kvm /etc/libvirt/
/etc/libvirt/qemu/ubuntu.xml:28:    <emulator>/nix/store/z5c2xzk9x0pj6x511w0w4gy9xl5wljxy-qemu-1.5.2-x86-only/bin/qemu-kvm</emulator>
```
I can also see the store path in virt-manager in Details->Overview->Hypervisor Details, but it is just shown as read-only info, it cannot be changed from there.

It is quite user unfriendly to have virt-manager break virtual machines like this, we should fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1200

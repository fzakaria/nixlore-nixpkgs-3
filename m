From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper
Date: Wed, 14 Feb 2018 18:59:48 +0000
Message-ID: <34972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34972
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I configured QEMU/KVM and connect virt-manager via "User session" to start a VM.

The VM has no network connection, so i try to set my ethernet interface as bridge. (I don't know what i'm doing)

![screenshot_2018-02-14_19-58-19](https://user-images.githubusercontent.com/91113/36222418-7fa7d88e-11c1-11e8-9023-ba1c1993ad5d.png)

Starting the VM fails now with this message:
```
Error starting domain: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper: No such file or directory

Traceback (most recent call last):
  File "/nix/store/xv0z2k1cxi3jgp8kqmksq68gvi1n6sw1-virt-manager-1.4.2/share/virt-manager/virtManager/asyncjob.py", line 89, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/xv0z2k1cxi3jgp8kqmksq68gvi1n6sw1-virt-manager-1.4.2/share/virt-manager/virtManager/asyncjob.py", line 125, in tmpcb
    callback(*args, **kwargs)
  File "/nix/store/xv0z2k1cxi3jgp8kqmksq68gvi1n6sw1-virt-manager-1.4.2/share/virt-manager/virtManager/libvirtobject.py", line 82, in newfn
    ret = fn(self, *args, **kwargs)
  File "/nix/store/xv0z2k1cxi3jgp8kqmksq68gvi1n6sw1-virt-manager-1.4.2/share/virt-manager/virtManager/domain.py", line 1489, in startup
    self._backend.create()
  File "/nix/store/s3pr9pb9awj3b0fn1fgrlvqjvycycpqz-libvirt-python-3.6.0/lib/python2.7/site-packages/libvirt.py", line 1062, in create
    if ret == -1: raise libvirtError ('virDomainCreate() failed', dom=self)
libvirtError: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper: No such file or directory
```

### Steps to reproduce

```
  # hypervisor virtualization
  boot.kernelModules = [ "kvm-intel" ];
  virtualisation.libvirtd.enable = true;
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.3001.395fe7f8bcb (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(davidak): `""`
 - channels(root): `"nixos-17.09.3001.395fe7f8bcb, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34972

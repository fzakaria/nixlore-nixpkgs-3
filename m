From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual: Running Tests example fails
Date: Wed, 06 Nov 2019 15:40:22 +0000
Message-ID: <72902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72902
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm following the NixOS manual on writing tests (from master).

file:///nix/store/86g18zz6pf4ha78syysl72gxcjsiynqj-nixos-manual-html/share/doc/nixos/index.html#sec-running-nixos-tests-interactively

It tells me to run the example: `nix-build login.nix` but it fails

```
...
machine: starting vm
machine # Formatting '/build/vm-state-machine/machine.qcow2', fmt=qcow2 size=536870912 cluster_size=65536 lazy_refcounts=off refcount_bits=16
machine # ioctl(KVM_CREATE_VM) failed: 16 Device or resource busy
machine # qemu-system-x86_64: failed to initialize KVM: Device or resource busy
```

I guess i need to have KVM configured, but the documentation don't states it.

Please confirm if this is actually the issue and add it to the manual.

It would also be helpful if the test fails directly with a clear error message instead of downloading all the stuff and fail later with some cryptic error message.

**To Reproduce**
Steps to reproduce the behavior:
1. clone nixpkgs
2. `cd nixos/tests/`
3. `nix-build login.nix`

**Expected behavior**

Naively following the steps in the manual should not lead to errors!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-hardware, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

My config.: https://github.com/davidak/nixos-config/blob/b8104ea681d1084d0288d58f592e9566c27141d1/machines/ethmoid/configuration.nix

On that machine i use VirtualBox instead of KVM.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72902

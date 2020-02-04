From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Tue, 04 Feb 2020 07:21:31 +0000
Message-ID: <65133.c581775882@nixpkgs.nixlore.dev>
In-Reply-To: <65133@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#issuecomment-581775882
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can test it with:
> $ nix-build ./nixos/ -A vmWithBootLoader --arg configuration '{ virtualisation.qemu.diskInterface = "virtio"; }' && ./result/bin/run-nixos-vm
> [...] tested vmWithBootloader on virtio, scsi and ide diskInterface values

Interface "virtio" (the default) and "ide" works fine here (master @ 2020-02-24, 804fbc9c875). "scsi" still fails though.

However, the reason I'm here is that `vmWithBootLoader` is broken for `boot.loader.systemd-boot.enable = true;` for any `diskInterface` value:

```
$ rm -f nixos.qcow2 && time nix-build ./nixos/ -A vmWithBootLoader --arg configuration '{ virtualisation.qemu.diskInterface = "virtio"; boot.loader.systemd-boot.enable = true; }' && ./result/bin/run-nixos-vm
these derivations will be built:
  /nix/store/ik97gp03f0m89294gdah9mab4qfqhq52-nixos-boot-disk.drv
  /nix/store/l6gvb1l3dccwnc0jr5amp31x7d7kp55a-run-nixos-vm.drv
  /nix/store/zb1dj4x9gmb6nj8zcb46ccql14kw6wmi-nixos-vm.drv
building '/nix/store/ik97gp03f0m89294gdah9mab4qfqhq52-nixos-boot-disk.drv'...
Formatting '/nix/store/xcgvhwd4vvaphg7919iznjrr16hy4b3s-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 cluster_size=65536 lazy_refcounts=off refcount_bits=16
QEMU 4.2.0 monitor - type 'help' for more information
(qemu) char device redirected to /dev/pts/0 (label serial0)
builder for '/nix/store/ik97gp03f0m89294gdah9mab4qfqhq52-nixos-boot-disk.drv' failed with exit code 1
cannot build derivation '/nix/store/l6gvb1l3dccwnc0jr5amp31x7d7kp55a-run-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zb1dj4x9gmb6nj8zcb46ccql14kw6wmi-nixos-vm.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zb1dj4x9gmb6nj8zcb46ccql14kw6wmi-nixos-vm.drv' failed
```

The failure mode for systemd-boot and the issue in the original post (reproducible now with `...diskInterface = "scsi"`) seems to be the same:

```
(qemu) char device redirected to /dev/pts/0 (label serial0)
builder for '/nix/store/ik97gp03f0m89294gdah9mab4qfqhq52-nixos-boot-disk.drv' failed with exit code 1
```

What's going on there?

UPDATE: So my build problems above were fixed by upgrading from NixOS 19.09 to 20.03 (51d115ac89d676345b05a0694b23bd2691bf708a).

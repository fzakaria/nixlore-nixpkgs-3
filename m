From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impurity causing initrd failing to build (due to filesystem/ext4)
Date: Fri, 20 May 2016 14:19:22 +0000
Message-ID: <15581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15581
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two different machines, same nixpkgs commit 6a142de011bb70003e6891aef7987e8409de724b (release-16.03)

On failing machine:

```
$ NIXOS_CONFIG=`pwd`/nixos/modules/virtualisation/nova-image.nix nix-build nixos -A config.system.build.initialRamdisk
these derivations will be built:
  /nix/store/szsgrz95ri6b8nafb2hjx4fysjzm8w6d-initrd.drv
building path(s) ‘/nix/store/6lcvva6gps6sy7kfy8z3r5z77gc1077l-initrd’
cp: missing destination file operand after '.'
Try 'cp --help' for more information.
builder for ‘/nix/store/szsgrz95ri6b8nafb2hjx4fysjzm8w6d-initrd.drv’ failed with exit code 1
error: build of ‘/nix/store/szsgrz95ri6b8nafb2hjx4fysjzm8w6d-initrd.drv’ failed
```

On working machine:

```
$ NIXOS_CONFIG=`pwd`/nixos/modules/virtualisation/nova-image.nix nix-build nixos -A config.system.build.initialRamdisk -K --check
checking path(s) ‘/nix/store/6lcvva6gps6sy7kfy8z3r5z77gc1077l-initrd’
30648 blocks
note: keeping build directory ‘/tmp/nix-build-initrd.drv-2’
error: derivation ‘/nix/store/szsgrz95ri6b8nafb2hjx4fysjzm8w6d-initrd.drv’ may not be deterministic: output ‘/nix/store/6lcvva6gps6sy7kfy8z3r5z77gc1077l-initrd’ differs from ‘/nix/store/6lcvva6gps6sy7kfy8z3r5z77gc1077l-initrd-check’
```
### Observations
- both using chroot
- both have the same hash

The failure seems to happen due to following line returning empty string in file pkgs/build-support/kernel/make-initrd.sh:

```
storePaths=$(perl $pathsFromGraph closure-*)
```

I'll check the difference in `$sourceRoot` now, but the conents should be the same?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15581

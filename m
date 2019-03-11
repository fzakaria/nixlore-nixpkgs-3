From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeModulesClosure referencing nonsensical modules
Date: Mon, 11 Mar 2019 17:47:32 +0000
Message-ID: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a fresh rebuild of nixos-unstable, `makeModulesClosure` is referencing a nonsensical value as a module alias.

```
building '/nix/store/5fkzyqcs4rz4520m4xh9vasmj93bbgf8-kernel-modules-shrunk.drv'...
kernel version is 5.0.0
root module: xhci_pci
root module: ahci
...SNIP...
/nix/store/nlvbs1gn0jp99ms65mb2bc6i0xjd7www-kernel-modules/lib/modules/5.0.0/kernel/lib/zstd/zstd_compress.ko.xz
/nix/store/nlvbs1gn0jp99ms65mb2bc6i0xjd7www-kernel-modules/lib/modules/5.0.0/kernel/fs/btrfs/btrfs.ko.xz
modinfo: ERROR: Module alias use_blk_mq=y not found.
modinfo: ERROR: Module alias use_blk_mq=y not found.
```

Interestingly, `dm_mod` is now in the list of `boot.initrd.kernelModules`, even though I am not referencing that option in `configuration.nix`:

```
$ nixos-option boot.initrd.kernelModules
Value:
[ "btrfs" "crc32c" "dm_mod" ]

Default:
[ ]
```

So something appears to be parsing `boot.kernelParams` to include modules with flags referenced there in the initrd. Here is my `boot.kernelParams` setting:

```
 $ nixos-option boot.kernelParams
Value:
[ "dm_mod.use_blk_mq=y" "i915.fastboot=1" "splash" "loglevel=4" ]

Default:
[ ]
```

The wisdom of parsing `boot.kernelParams` for initrd modules aside, the parsing logic is likely incorrect and should discard the flag value rather than attempting to search for a module with that name.

This doesn't actually break the build for me, but any name collision between a flag and a real module could certainly do something the user doesn't expect.

### Steps to reproduce

- Include the following in `configuration.nix`:

```nix
boot.kernelParams = [ "dm_mod.use_blk_mq=y" ];
```

- Run `nixos-rebuild switch`.
- Note the aforementioned errors in the log output.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.13, NixOS, 19.09pre172038.5d3fd3674a6 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - channels(tad): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57421

From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zswap: loading modules to late
Date: Sat, 11 Aug 2018 14:19:10 +0000
Message-ID: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
At least these missing in the early steps of the boot process:
- lz4
- z3fold

This is the same issue as https://github.com/NixOS/nixpkgs/issues/18533. There is of course the easy solution of compiling those modules into the kernel, but other distributions seem to be able to do this with modules - so what are we doing different in our early startup scripts? Is it just a problem with zswap, or are there other modules (fs, md/dm, ...) affected?

I'll look into this later, but im happy about any leads people give me.

### Steps to reproduce
```
boot.kernelParams = [ "zswap.enabled=1" "zswap.compressor=lz4" "zswap.zpool=z3fold" ]
boot.initrd.kernelModules = [ "lz4" "z3fold" ];
```
```
$ dmesg | grep -i z3fold
[    0.252168] zswap: zpool z3fold not available, using default zbud
[    0.822065] stage-1-init: loading module z3fold...
$ dmesg | grep -i lz4
[    0.252120] zswap: compressor lz4 not available, using default lzo
[    0.818979] stage-1-init: loading module lz4...
```
```
$ echo lz4 > /sys/module/zswap/parameters/compressor
$ echo z3fold > /sys/module/zswap/parameters/zpool
$ grep -R . /sys/module/zswap/parameters
/sys/module/zswap/parameters/same_filled_pages_enabled:Y
/sys/module/zswap/parameters/enabled:Y
/sys/module/zswap/parameters/max_pool_percent:25
/sys/module/zswap/parameters/compressor:lz4
/sys/module/zswap/parameters/zpool:z3fold
```

## Technical details
```
nix-shell -I nixpkgs=/nixpkgs -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.12, NixOS, 18.09.git.5653b12 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - channels(bali): `"nixos-18.09pre140958.696c6bed4e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44901

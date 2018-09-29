From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.webtorrent-cli install fails: node-gyp-build: command not found
Date: Sat, 29 Sep 2018 14:12:11 +0000
Message-ID: <47525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47525
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
> bufferutil@4.0.0 install /nix/store/ldarhnqi67kpirsps6rxbcfbin26s0kg-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/bufferutil
> node-gyp-build

sh: node-gyp-build: command not found
npm ERR! file sh
npm ERR! code ELIFECYCLE
npm ERR! errno ENOENT
npm ERR! syscall spawn
npm ERR! bufferutil@4.0.0 install: `node-gyp-build`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the bufferutil@4.0.0 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2018-09-29T13_54_07_629Z-debug.log
builder for '/nix/store/mjravfl1x2pkhxkphb707y19a741hhxp-node-webtorrent-cli-1.12.3.drv' failed with exit code 1
cannot build derivation '/nix/store/fzqd3iccl4987id03mhiln79gi0xwsw0-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hniha157phxc1d0lj7q2mg7w03mpz22h-nixos-system-klink-19.03pre153701.46651b82b87.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hniha157phxc1d0lj7q2mg7w03mpz22h-nixos-system-klink-19.03pre153701.46651b82b87.drv' failed
$ which node-gyp-build
/run/current-system/sw/bin/node-gyp-build
```

### Steps to reproduce

install `pkgs.nodePackages.webtorrent-cli`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 19.03pre153701.46651b82b87 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(tycho): `"nixos-19.03pre153701.46651b82b87, nixos-unstable-small-19.03pre153842.a29ea58ae55, nixpkgs-19.03pre153840.14dbccec786"`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - nixpkgs: `/home/tycho/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47525

From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amazonka-core fails to build after recent hackage update
Date: Sun, 01 Apr 2018 19:40:59 +0000
Message-ID: <38306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38306
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

after b79f68ae7a83d3aea2110c5b73057602ea2cda09 (automated hackage update from @peti), `amazonka-core` does not build:
```
$ nix-build -A haskellPackages.amazonka-core
these derivations will be built:
  /nix/store/pxswfhggma6phy6p3ba8dm45gixrm1dd-amazonka-core-1.5.0.drv
...
Setup: Encountered missing dependencies:
conduit >=1.1 && <1.3
```
## Technical details

$ NIX_PATH=nixpkgs=/home/matt/git/nixos/nixpkgs nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09.git.177acf2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/home/matt/git/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38306

From: "Andrei-Pozolotin" <Andrei-Pozolotin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fails silently: nix-env -v -i -A nixos.oraclejdk8
Date: Sat, 14 Apr 2018 22:21:35 +0000
Message-ID: <38952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38952
X-GitHub-Login: Andrei-Pozolotin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1. `oraclejdk8` install supposed to complain abut missing files via `requireFile`:
[jdk-linux-base.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix#L74
)

2. instead, it fails silently: 
```
nix-env -v -i -A nixos.oraclejdk8
```
3. `nix-env` output:
```
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/minver.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/impure.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/booter.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/lists.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/trivial.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/systems/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/attrsets.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/systems/inspect.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/linux/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/stage.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/fixed-points.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/adapters.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/build-support/trivial-builders.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/splice.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/all-packages.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/top-level/aliases.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/generic/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/customisation.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/systems/parse.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/types.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/strings.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/options.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/tools/text/gawk/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/servers/x11/xorg/default.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/systems/platforms.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/development/compilers/oraclejdk/jdk8cpu-linux.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/pkgs/stdenv/generic/check-meta.nix'
evaluating file '/nix/store/sklv4fs0201z0dbh7qbmq6ymlfkc6dmx-nixos/nixos/lib/licenses.nix'
evaluating file '/nix/store/ilwxyvdl31hcmsjaa4p7a7wdvgaal18d-env-manifest.nix'
evaluating file '/usr/share/nix/corepkgs/buildenv.nix'
evaluating file '/usr/share/nix/corepkgs/config.nix'
```
## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(user0): `"nixos, nixpkgs"`
 - nixpkgs: `/home/user0/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38952

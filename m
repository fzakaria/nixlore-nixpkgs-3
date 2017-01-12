From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve documentation on how to generate NixOS ISO
Date: Thu, 12 Jan 2017 20:58:59 +0000
Message-ID: <21840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21840
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Following steps in [NixOS Manual chapter 31.](http://nixos.org/nixos/manual/index.html#sec-building-cd) failes.

### Steps to reproduce
#### Approach setting NIXOS_CONFIG in read-only nixos/
```
$ export NIXOS_CONFIG=/etc/nixos/configuration.nix
$ cd ~/.nix-defexpr/channels_root/nixos/nixos
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
error: attribute ‘isoImage’ in selection path ‘config.system.build.isoImage’ not found
```
Analysis: nixos/default.nix includes via ./lib/from-env.nix NIXOS_CONFIG and not nixos-config.

#### Approach without NIXOS_CONFIG in read-only nixos/

```
$ cd ~/.nix-defexpr/channels_root/nixos/nixos
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
...
error: creating a garbage collector root (/nix/store/933gjnzyi22z4l0qbsnhvm7r7136g144-nixos-17.03pre98682.f673243/nixos/nixos/result) in the Nix store is forbidden (are you running nix-build inside the store?)
```
It seems, that write access is needed in current working directory.

#### Approach without NIXOS_CONFIG in writeable nixos/
```
$ git clone --branch nixos-unstable https://github.com/NixOS/nixpkgs-channels.git nixpkgs
$ cd nixpkgs/nixos
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
...
Making image hybrid...
/nix/store/askpf8v8gmy14cwqayn0yx0h88zl8cyz-nixos-17.03.git.f673243-x86_64-linux.iso
```
It created an image, but without my custom configuration.nix.

## Technical details

* System: 17.03pre98682.f673243 (Gorilla)
* Nix version: 1.11.5
* Nixpkgs version: 17.03pre98682.f673243

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21840

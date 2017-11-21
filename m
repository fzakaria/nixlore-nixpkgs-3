From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parallels-guest.nix is broken
Date: Tue, 21 Nov 2017 01:54:52 +0000
Message-ID: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Configuring NixOS to use Parallels Tools is impossible. 
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/parallels-guest.nix

### Steps to reproduce
1. Install NixOS as a Parallels guest VM on Mac
2. Add `hardware.parallels.enable = true;` to nix config and run `nixos-rebuild switch`
3. Expect the following error
```
***
Please, place Parallels Tools for Linux image into Nix store
using either
  nix-store --add-fixed sha256 prl-tools-lin.iso
or
  nix-prefetch-url file://path/to/prl-tools-lin.iso

***
```
4. Copy the `prl-tools-lin.iso` from the Mac /Applications folder into NixOS
5. As advised, run one of the above commands to add the .iso file
7. Re-run `nixos-rebuild switch` which (unexpectedly) repeats the same error in step 3

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2075.ac35504065 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31882

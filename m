From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.makeInitrd incorrectly uses baseNameOf for derivation name
Date: Tue, 15 Jan 2019 14:08:28 +0000
Message-ID: <53987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53987
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`makeInitrd`  uses `exportReferencesGraph`, but generates nix store names based on `baseNameOf`. However, this doesn't work if you try to build an initrd with filenames that aren't valid derivation names, say for example a systemd based initrd with template unit files:

https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/build-support/kernel/make-initrd.nix

### Steps to reproduce

Try build the following derivation:
```nix
let pkgs = import <nixpkgs> {};
in
  pkgs.makeInitrd {
    contents = [{
      symlink = "/etc/systemd/system/autovt@.service";
      object = "${pkgs.systemd}/example/systemd/system/autovt@.service";
    }];
  }

```
```
 nix-build repro.nix 
these derivations will be built:
  /nix/store/qi84ww9gaac87c6k3r2zigsmvv2lbhsb-initrd.drv
error: invalid character '@' in name 'closure-autovt@.service'
```
## Solution

Instead of `baseNameOf`, use some incrementing counter

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53987

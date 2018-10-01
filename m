From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom is broken in master
Date: Mon, 01 Oct 2018 19:58:19 +0000
Message-ID: <47622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47622
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After upgrading to 18.09, zoom broke (this did work with 18.03):
```
unpacking 'https://github.com/NixOS/nixpkgs/archive/master.tar.gz'...
replacing old 'zoom-us-2.0.106600.0904'
installing 'zoom-us-2.0.106600.0904'
building '/nix/store/8jx781cs6hndn6s7fwa460czd23mlk0h-user-environment.drv'...
created 2215 symlinks in user environment
/nix/store/qy92ych8rmq17xdhsij3nabhhiay1a7f-zoom-us-2.0.106600.0904/share/zoom-us/zoom: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```
### Steps to reproduce
```
nix-env  -i $(nix-build -E 'let pkgs = (import <nixpkgs> {config = {allowUnfree = true;};}); in with pkgs; zoom-us.overrideAttrs (sup: { src = (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/master.tar.gz") {}).zoom-us.src;})') &&
"${HOME}"/.nix-profile/bin/zoom-us
```
## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 18.09.git.b550b7d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47622

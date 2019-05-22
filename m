From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: java from openjdk compaints about missing libxcb
Date: Wed, 22 May 2019 04:56:18 +0000
Message-ID: <61854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61854
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
java from OpenJDK does not start due to missing libxcb.so.1. Java applications (netbeans, etc.) can't start either and show the same error.

### Steps to reproduce
```
$ nix-shell -p openjdk
$ java
java: error while loading shared libraries: libxcb.so.1: cannot open shared object file: No such file or directory
```
## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gxj9j4hakldfydg7yk0161321x5ls31h-nix-info
copying path '/nix/store/gxj9j4hakldfydg7yk0161321x5ls31h-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.33.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.4 (Maipo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(nixadm): `"nixpkgs-19.09pre180301.650a295621b"`
 18.03pre117327.3fe7cddc30"`
 - nixpkgs: `/u/nixadm/.nix-defexpr/channels_nixadm/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61854

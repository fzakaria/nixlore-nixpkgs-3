From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netpbm: TIFF converters missed
Date: Sat, 07 Dec 2019 13:39:35 +0000
Message-ID: <75156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75156
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Netpbm misses TIFF converters, such as `tifftopnm`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `nixpkgs.netpbm`
2. Try to find some `tiffto*` commands.

**Expected behavior**
TIFF converters installed with Netpbm.

**Additional context**
libtiff is required to build the following Netpbm programs: `pamtotiff`, `pnmtotiff`, `pnmtotiffcmyk` and
`tifftopnm` ([Netobm Library Prerequisites](http://netpbm.sourceforge.net/prereq.html)). Indeed `libtiff` is input for the `nixpkgs.netpbm`, but TIFF converters are missed.

**Metadata**
`nix run nixpkgs.nix-info -c nix-info -m` output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03.git.3140fa8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/home/user/src/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75156

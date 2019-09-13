From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tesseract does not compile anymore
Date: Fri, 13 Sep 2019 16:31:08 +0000
Message-ID: <68683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68683
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to install k2pdfopt today from unstable, but it failed to install:
```
nix-build "<nixpkgs>" -A k2pdfopt
these derivations will be built:
  /nix/store/ly48sxh0dwizgdnf4v0chzdgqal6vmsf-tesseract-4.1.0.drv
  /nix/store/84h11s0dd22z4w17mhlz6av5wbys86xq-tesseract-4.1.0.drv
  /nix/store/l93acgcka6hz2p8q24hdbz6ahi4zdlg7-k2pdfopt-2.51a.drv
building '/nix/store/ly48sxh0dwizgdnf4v0chzdgqal6vmsf-tesseract-4.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/40rk3kn9bg3fal61qg8cli4rrgapafzq-source
source root is source
patching sources
applying patch /nix/store/f6jp2gw4cwr77jhdizf35mjd9h087p4i-tesseract.patch
patching file src/api/Makefile.am
Hunk #1 FAILED at 42.
1 out of 1 hunk FAILED -- saving rejects to file src/api/Makefile.am.rej
builder for '/nix/store/ly48sxh0dwizgdnf4v0chzdgqal6vmsf-tesseract-4.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/84h11s0dd22z4w17mhlz6av5wbys86xq-tesseract-4.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l93acgcka6hz2p8q24hdbz6ahi4zdlg7-k2pdfopt-2.51a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l93acgcka6hz2p8q24hdbz6ahi4zdlg7-k2pdfopt-2.51a.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Update latest unstable channel
2. install k2pdfopt: `nix-build "<nixpkgs>" -A k2pdfopt`

**Expected behavior**
I'd like it to compile.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(leo): `""`
 - channels(root): `"home-manager, nixos-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: k2pdfopt
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68683

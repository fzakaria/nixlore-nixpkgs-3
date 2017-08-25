From: "robinvd" <robinvd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grantleetheme does not build
Date: Fri, 25 Aug 2017 19:11:40 +0000
Message-ID: <28571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28571
X-GitHub-Login: robinvd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
build patch error while building grantleetheme (trying to install akregator)

### Steps to reproduce
```
git clone https://github.com/NixOS/nixpkgs
nix-env -iA kdeApplications.grantleetheme -f ./nixpkgs/
```

```
installing ‘grantleetheme-17.08.0’
these derivations will be built:
  /nix/store/jg9mqhd4kjg3hgbqripgk2vdx6hpyzcx-grantleetheme-17.08.0.drv
building path(s) ‘/nix/store/whprz71i9cqh56kxkfsk46isc171y476-grantleetheme-17.08.0’
unpacking sources
unpacking source archive /nix/store/4q8hhdgx60pv0v2ylvmfqmhwnk9ahnwi-grantleetheme-17.08.0.tar.xz
source root is grantleetheme-17.08.0
setting SOURCE_DATE_EPOCH to timestamp 1502412889 of file grantleetheme-17.08.0/po/zh_TW/libgrantleetheme.po
patching sources
applying patch /nix/store/cfflb7mpm74xcmafb0wq8dcc8kmlp91k-grantleetheme_check_null.patch
patching file src/grantleetheme.cpp
Hunk #1 FAILED at 102.
Hunk #2 FAILED at 208.
2 out of 2 hunks FAILED -- saving rejects to file src/grantleetheme.cpp.rej
builder for ‘/nix/store/jg9mqhd4kjg3hgbqripgk2vdx6hpyzcx-grantleetheme-17.08.0.drv’ failed with exit code 1
error: build of ‘/nix/store/jg9mqhd4kjg3hgbqripgk2vdx6hpyzcx-grantleetheme-17.08.0.drv’ failed

```
## Technical details

* System: NixOS: `17.03`
* Nix version: nix-env (Nix): `1.11.13`
* Nixpkgs version: `17.03.1700.51a83266d1`
* Sandboxing enabled: `false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28571

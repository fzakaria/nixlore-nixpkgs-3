From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd broken
Date: Thu, 08 Feb 2018 15:50:50 +0000
Message-ID: <34740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
dhcpcd is broken on master

See also https://hydra.nixos.org/build/68820765

### Steps to reproduce
```
$ nix-build -A dhcpcd
these derivations will be built:
  /nix/store/kkg2xrly7hlfccm539q7zypnpg9qmjx9-dhcpcd-6.11.5.drv
building '/nix/store/kkg2xrly7hlfccm539q7zypnpg9qmjx9-dhcpcd-6.11.5.drv'...
unpacking sources
unpacking source archive /nix/store/2f173jk2hwsbl8mhc5xsf1i3rciy01hx-dhcpcd-6.11.5.tar.xz
source root is dhcpcd-6.11.5
setting SOURCE_DATE_EPOCH to timestamp 1476000437 of file dhcpcd-6.11.5/test/test_hmac_md5.c
patching sources
configuring
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/cz3mn469fw248idhf0wlk7vq9z1xgd54-dhcpcd-6.11.5 --sysconfdir=/etc --localstatedir=/var
configure args: --disable-static --disable-dependency-tracking --prefix=/nix/store/cz3mn469fw248idhf0wlk7vq9z1xgd54-dhcpcd-6.11.5 --sysconfdir=/etc --localstatedir=/var
Deriving operating system from ... x86_64-unknown-linux
Configuring dhcpcd for ... linux
./configure: line 259: syntax error: support for $((arith)) is disabled
builder for '/nix/store/kkg2xrly7hlfccm539q7zypnpg9qmjx9-dhcpcd-6.11.5.drv' failed with exit code 2
error: build of '/nix/store/kkg2xrly7hlfccm539q7zypnpg9qmjx9-dhcpcd-6.11.5.drv' failed
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.1, NixOS, 18.03.git.355de06 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-18.03pre126729.2e4aded3669"`
 - channels(rschuetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

/cc @edolstra @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34740

From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal not packaged correctly on macOS (dyld: Library not loaded: libgif.dylib)
Date: Wed, 08 Jan 2020 08:57:56 +0000
Message-ID: <77301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77301
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gdal for macOS is not packaged correctly. Running `ogr2ogr` fails with the following error:
```
$ ogr2ogr 
dyld: Library not loaded: libgif.dylib
  Referenced from: /nix/store/89frkjskn1pdzcp5fm5gc68snmaa41im-gdal-3.0.1/bin/ogr2ogr
  Reason: image not found
Abort trap: 6
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p gdal`
2. `ogr2ogr`


**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(tomc): `"nixpkgs-20.03pre207249.7e8454fb856, nixpkgs-unstable-20.03pre207249.7e8454fb856"`
 - channels(root): `"nixpkgs-20.03pre207249.7e8454fb856, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
attribute:
 - gdal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77301

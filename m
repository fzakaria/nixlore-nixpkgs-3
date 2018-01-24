From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?gdal_binary_not_built_correctly_for_Mac_OS_X_(dyld:_=E2=80=A6_i?= =?utf-8?q?mage_not_found)?=
Date: Wed, 24 Jan 2018 07:58:00 +0000
Message-ID: <34216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34216
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install gdal so that I can use its `ogr2ogr` command line tool. It appears that the binary which was built by hydra is not built correctly, as the command fails because it can't find a library. See below.

### Steps to reproduce
```
$ nix-shell -p gdal --command ogr2ogr                                                                                                                                                                8:53
dyld: Library not loaded: /nix/store/mms1hs2h4z75q4hr87lck23b9ccssjz6-mariadb-connector-c-2.3.4/lib/libmariadb.2.dylib
  Referenced from: /nix/store/3mxgcc7205nv4izy7ms19dxryx7jqx73-gdal-2.2.3/bin/ogr2ogr
  Reason: image not found
```
The path is wrong, the correct path would be: /nix/store/mms1hs2h4z75q4hr87lck23b9ccssjz6-mariadb-connector-c-2.3.4/lib/mariadb/libmariadb.2.dylib. Note the extra `mariadb/` folder inside `lib/`.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(tomc): `"nixpkgs-18.03pre125997.a8d0b805b19"`
 - nixpkgs: `/Users/<me>/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34216

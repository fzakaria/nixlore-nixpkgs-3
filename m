From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Owncloudclient build is failing on 16.03
Date: Sat, 16 Jul 2016 18:05:44 +0000
Message-ID: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package `owncloudclient` fails to compile.
### Steps to reproduce

Add `owncloudclient` to `configure.nix` and do a `nixos-rebuild`.
## Technical details

The package fails with

`/tmp/nix-build-owncloud-client-1.7.1.drv-0/mirall-1.7.1/csync/src/httpbf/src/httpbf.c:45:26: error: ISO C does not support '__FUNCTION__'`

The issue is that gcc 5 complains about the nonstandard `__FUNCTION__.` This issue can be fixed by replacing `__FUNCTION__` with `__func__`.

There exists a patch on [Archlinux](http://www.mailbrowse.com/archlinux-arch-commits/281592.html) (rev 134339, owncloud-client/trunk/gcc-5.patch)
- System: (NixOS: 16.03)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.973.8bf31d7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17016

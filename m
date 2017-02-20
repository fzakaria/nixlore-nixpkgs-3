From: "yamad" <yamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg-server 1.19.1 breaks on darwin
Date: Mon, 20 Feb 2017 23:33:20 +0000
Message-ID: <23027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23027
X-GitHub-Login: yamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit 2dba30af721d452000917a55a21a722331b113df broke xorg-server for OS X Darwin on my machine. It errors out during the patch stage, same as reported in the Travis CI build: https://travis-ci.org/NixOS/nixpkgs/builds/200931915.

The log says:

```
unpacking source archive /nix/store/cdrd23zc0jnnlfi2qczgmjkahjhiphhr-xorg-server-1.19.1.tar.bz2
source root is xorg-server-1.19.1
setting SOURCE_DATE_EPOCH to timestamp 1484169768 of file xorg-server-1.19.1/INSTALL
patching sources
applying patch /nix/store/k11g8drjmwkaax67pv6zbgxgw0jg941d-0002-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch
patching file hw/xfree86/Makefile.am
Hunk #1 FAILED at 48.
Hunk #2 succeeded at 137 (offset 2 lines).
1 out of 2 hunks FAILED -- saving rejects to file hw/xfree86/Makefile.am.rej
```

### Steps to reproduce

1) Sync nixpkgs past commit 2dba30
2) nix-env -i xorg-server

## Technical details

* System: Darwin, OS X 10.11.6
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101638.8697fb9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23027

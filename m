From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: strip embedded file name
Date: Wed, 01 Nov 2017 10:30:08 +0000
Message-ID: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Python compile .pyc files with source filename built into them. For example, here is result of one decompilation:
```
$ uncompyle6 $b1/__init__.pyc
# uncompyle6 version 2.13.2
# Python bytecode 2.7 (62211)
# Decompiled from: Python 2.7.13 (default, Dec 17 2016, 20:05:07)
# [GCC 6.4.0]
# Embedded file name: /tmp/nix-build-python2.7-backports.shutil_get_terminal_size-1.0.0.drv-0/backports.shutil_get_terminal_size-1.0.0/dist/tmpbuild/backports.shutil-get-terminal-size/backports/__init__.py
from pkgutil import extend_path
__path__ = extend_path(__path__, __name__)
# okay decompiling /nix/store/rqwkwjv1jkm4dykymcvvmni0zy2i472y-python2.7-backports.shutil_get_terminal_size-1.0.0/lib/python2.7/site-packages/backports/__init__.pyc

$ uncompyle6 $b2/__init__.pyc
# uncompyle6 version 2.13.2
# Python bytecode 2.7 (62211)
# Decompiled from: Python 2.7.13 (default, Dec 17 2016, 20:05:07)
# [GCC 6.4.0]
# Embedded file name: /build/configparser-3.5.0/dist/tmpbuild/configparser/backports/__init__.py
from pkgutil import extend_path
__path__ = extend_path(__path__, __name__)
# okay decompiling /nix/store/glny1ajfrqwyvjpn1rgnjqdjsndkc3vl-python2.7-configparser-3.5.0/lib/python2.7/site-packages/backports/__init__.pyc
```
Both files were produced from same source code and same nixpkgs version, but differ in source file name. We should strip this embedded file name either during compilation (patch Python) or in post-fixup phase.

There is an example of stripping done in https://github.com/codewarrior0/pyinstaller/commit/a77005811b2e036515ee6d5900bb8b7c6a456c67

Debian overcomes this issue by compiling .pyc on a user machine.

### Steps to reproduce
```
with import <nixpkgs> { };
pythonFull.withPackages (ps: with ps; [
    ipython
    pylint
])
```
This results into a collision. Source .py files differ indeed, but only in comments.

## Technical details

* Nixpkgs version: 18.03.pre.799435b
* Sandboxing enabled: no

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31080

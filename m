From: "minkkinen" <minkkinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spideroak GUI does not work in unstable
Date: Thu, 16 Mar 2017 20:42:45 +0000
Message-ID: <23960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23960
X-GitHub-Login: minkkinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Spideroak GUI does not work in NixOS unstable. When running `spideroak`, I get this error:
```py
Traceback (most recent call last):
  File "<string>", line 6, in <module>
  File "__main__.py", line 128, in <module>
  File "__main__SpiderOakONE__.py", line 181, in <module>
  File "__main__SpiderOakONE__.py", line 166, in main
  File "oak/Oak.py", line 24, in <module>
  File "PyQt4/QtGui.py", line 26, in <module>
  File "PyQt4/QtGui.py", line 17, in _bbfreeze_import_dynamic_module
ImportError: /nix/store/ryr8czzrj0mz55hilim215l7ydaryarq-spideroak-6.0.1/opt/SpiderOakONE/lib/libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/lbq1pdql98h7xh25j4rx8k7gyrvy77fa-libpng-apng-1.6.28/lib/libpng16.so.16)
```
As far as I am able to tell, headless mode runs fine.

### Steps to reproduce

Install spideroak and try to run `spideroak`.

## Technical details

* System: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre102667.2839b10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23960

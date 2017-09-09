From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Sat, 09 Sep 2017 15:33:09 +0000
Message-ID: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ctypes.util.find_library()` doesn't return anything on Python 3.4 and 3.5. This breaks `python35.pkgs.cffi` which is needed for TensorFlow on Python 3 (prebuilt TensorFlow doesn't support Python 3.6).

### Steps to reproduce
```
 nixpkgs git:(master) ✗ nix-build -A python3 
/nix/store/g8prw6jy2yvrww8kfmsdyzja66dbm0sl-python3-3.6.2
 nixpkgs git:(master) ✗ result/bin/python
Python 3.6.2 (default, Jul 17 2017, 03:45:41) 
[GCC 6.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ctypes.util
>>> ctypes.util.find_library("m")
'libm.so.6'
>>> 
 nixpkgs git:(master) ✗ nix-build -A python35
/nix/store/8lh4pxhhi4cx00pp1zxpz9pqyy44kjm6-python3-3.5.4
 nixpkgs git:(master) ✗ result/bin/python
Python 3.5.4 (default, Aug  7 2017, 08:13:11) 
[GCC 6.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ctypes.util
>>> ctypes.util.find_library("m")
>>> 
```
## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) e960eb0bf579b1e5afc58a207539d46bf21b7416

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29154

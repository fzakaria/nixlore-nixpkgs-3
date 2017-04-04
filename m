From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-rtags: broken
Date: Tue, 04 Apr 2017 11:24:20 +0000
Message-ID: <24618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24618
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
emacs rtags won't install:
```
building path(s) ‘/nix/store/mldb0qbhl8nilrkvpmchgd729c5b5bj1-emacs-rtags-2.0’
unpacking sources
unpacking source archive /nix/store/v28hkqcza1kcx8qd13gqrcf0m9jlcns9-rtags-f85bd60
source root is rtags-f85bd60
patching sources
configuring
configure flags: --prefix=/nix/store/mldb0qbhl8nilrkvpmchgd729c5b5bj1-emacs-rtags-2.0  
/nix/store/zz7zy695h8lrhbqm4p587ixz84bqkzda-stdenv/setup: ./configure: /bin/bash: bad interpreter: No such file or directory
builder for ‘/nix/store/sjrsr2x7w6p60fiff2zr67pi6b6zc76i-emacs-rtags-2.0.drv’ failed with exit code 126
cannot build derivation ‘/nix/store/yv76nsi8qpi7vblcwbfgf6f607l5r7r3-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bzsd7hhg0mkkcpk2qbnw025sb0dy99y5-nixos-system-lenovo-17.03.882.d1c477e007.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bzsd7hhg0mkkcpk2qbnw025sb0dy99y5-nixos-system-lenovo-17.03.882.d1c477e007.drv’ failed

```
trying to add to configuration.nix  emacs25PackagesNg.rtags

### Steps to reproduce
trying to add to configuration.nix  emacs25PackagesNg.rtags produces the error above

## Technical details

* System: 17.03.882.d1c477e007 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.882.d1c477e007"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24618

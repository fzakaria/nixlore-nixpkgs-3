From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avrgcclibc fails to build
Date: Sun, 13 Aug 2017 00:45:40 +0000
Message-ID: <28220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28220
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package `avrgcclibc` fails to build with the error:
```
checking dependency style of avr-gcc... gcc3
checking for avr-ranlib... ranlib
checking for avr-ar... ar
configure: error: Wrong assembler found; check the PATH!
builder for ‘/nix/store/08bhr9qkx2dyjk42v5ypgvxlxhw7gjl5-avr-gcc-libc.drv’ failed with exit code 1
```
I did a git bisect to determine this issue was a result of 093cc00cdd.
CC @Ericson2314

### Steps to reproduce

`nix-build "<nixpkgs>" -A avrgcclibc`

for a version of nixpkgs after 093cc00cdd

## Technical details

* System: 17.09.git.5476a54 (Hummingbird)
* Nix version:  (Nix) 1.11.13
* Nixpkgs version: 17.09.git.5476a54c1d
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28220

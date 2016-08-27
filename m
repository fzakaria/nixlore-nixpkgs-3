From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc can't be built on darwin
Date: Sat, 27 Aug 2016 22:52:33 +0000
Message-ID: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package `glibc` don't builds on darwin.

(I want to use `iconv` in nix-shell.)
### Steps to reproduce

```
nix-shell -p glibc --show-trace -f ~/code/nixpkgs/
error: syntax error, unexpected ')', at (string):1:102
nix-env -iA glibc -f ~/code/nixpkgs/
error: assertion failed at /Users/davidak/code/nixpkgs/pkgs/development/libraries/glibc/default.nix:8:1
```
## Technical details
- System: OS X 10.10.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: git master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18048

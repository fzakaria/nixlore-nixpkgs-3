From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpdf is broken on darwin
Date: Mon, 12 Feb 2018 20:04:14 +0000
Message-ID: <34907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
CMake Error in xpdf-qt/CMakeLists.txt:
  No known features for CXX compiler

  "Clang"

  version 4.0.1.
```
First breakage by e42c62e05f47c221a393722456d97cac8043df94

https://hydra.nixos.org/job/nixpkgs/trunk/xpdf.x86_64-darwin/all?page=3
Last success 2017-08-21

### Steps to reproduce
```
nix-shell -p xpdf
```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels: `"nixpkgs-17.03pre92678.1bd4c08"` <- current master

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34907

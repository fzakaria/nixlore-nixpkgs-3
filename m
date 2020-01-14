From: "darlentar" <darlentar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All modules are not bundled in ber_metaocaml package
Date: Tue, 14 Jan 2020 14:36:59 +0000
Message-ID: <77680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77680
X-GitHub-Login: darlentar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
All modules are not bundled in ber_metaocaml package.

**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell --pure -E 'with import <nixpkgs> {}; runCommand "dummy" {buildInputs=[pkgs.ber_metaocaml];} ""'
[nix-shell:/tmp/nixpkgs]$ ocaml -I +compiler-libs
        OCaml version 4.07.1

# open Optcompile;;
Error: Unbound module Optcompile
# 
```
**Expected behavior**
```
nix-shell --pure -E 'with import <nixpkgs> {}; runCommand "dummy" {buildInputs=[pkgs.ber_metaocaml];} ""'
[nix-shell:/tmp/nixpkgs]$ ocaml -I +compiler-libs
        OCaml version 4.07.1

# open Optcompile;;
# 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77680

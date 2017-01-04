From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin reproducible builds
Date: Wed, 04 Jan 2017 02:35:35 +0000
Message-ID: <21629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21629
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, Darwin stdenv doesn't have reproducible builds. According to [this post](http://stackoverflow.com/questions/21765444/clang-compiler-produces-different-object-files-from-same-sources) it looks like Clang _should_ support reproducible builds. It looks like macOS has some special PIE/ASLR that may be contributing to this.

Does anyone have insight on what's going on? Perhaps passing ```--no_pie``` to LLVM configure will fix something?

### Steps to reproduce
```sh
$ nix-build -A hello --check
...
error: derivation ‘/nix/store/cq72li3c6vs7vabnlikfrz5vmjd4syj1-hello-2.10.drv’ may not be deterministic: output ‘/nix/store/la0bdn94l74vscz7bivhvi6qg7ih3v0p-hello-2.10’ differs
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS Sierra 10.12.2
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21629

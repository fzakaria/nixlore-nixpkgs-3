From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Tue, 30 Oct 2018 17:56:25 +0000
Message-ID: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Evaluation complains that `llvmPackages` attribute doesn't exist in `targetPackages`.

Indeed, investigating with `nix repl` suggests `targetPackages` only contains `stdenv`.

### Steps to reproduce

* `$ nix build -f channel:nixos-unstable pkgsCross.musl64.clang`

OR

`$ nix build -f channel:nixos-unstable pkgsCross.aarch64-multiplatform.clang`

and so on.

FWIW occurs when directly setting `crossSystem` instead of using convenience `pkgsCross`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49475

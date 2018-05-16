From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling Clang fails because clang-tblgen must be run.
Date: Wed, 16 May 2018 18:26:55 +0000
Message-ID: <40602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40602
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Like LLVM (see https://github.com/NixOS/nixpkgs/issues/39170), clang needs a tblgen binary that's both built and run at package build time, and this is problematic for cross-compiling clang itself for the same reasons. Unfortunately, unlike llvm-tblgen, clang-tblgen is not installed by clang's build system.

There was a patch upstream to fix this:

https://reviews.llvm.org/D10916#change-9P8m0KkVhKUz

But it was rejected on the premise that clang-tblgen isn't useful for anything other than building clang. Given this, I'm not sure what upstream views as the "right" way to cross-compile clang. Perhaps you're meant to just build a native clang-tblgen manually and use that?

As a workaround we could apply the rejected makefile patch so that clang-tblgen gets installed, then use `${buildPackages.clang}/bin/clang-tblgen` when `buildPlatform != hostPlatform`.

### Steps to reproduce
In nixpkgs master: `nix-build -E "with import ./default.nix {crossSystem = (import ./lib).systems.examples.aarch64-multiplatform;}; llvmPackages_5.clang"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40602

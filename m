From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel 0.4 doesn't build on Darwin
Date: Thu, 19 Oct 2017 20:44:24 +0000
Message-ID: <30590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30590
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We didn't have it working before TensorFlow started to build from source, but we need it now to fix TensorFlow on Darwin. Unfortunately I don't have a Mac so I can't tackle this problem efficiently. Current error on Hydra:
```
🍃  Building Bazel from scratch......./usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /private/tmp/nix-build-bazel-0.4.5.drv-0/bazel_6mTHoLID/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/ncvjpvcpsixl8vx2g8nm71m25xyhx67w-stdenv-darwin/setup: line 1055: ./output/bazel: No such file or directory
```
How should this be fixed?

Worst case I'll retain TensorFlow binary packages specially for Darwin.

### Steps to reproduce

1. `nix-build -A bazel_0_4`

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 9a84b52c931ab4e419adb29e04877dd5e41a2f77

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30590

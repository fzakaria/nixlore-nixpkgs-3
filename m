From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Tue, 12 Jun 2018 20:02:32 +0000
Message-ID: <41900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splicing is broken here in libcxxabi:

```
error: while evaluating the attribute 'depsBuildTarget' of the derivation 'aarch64-apple-ios-ghc-8.2.2' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'llvm-3.9.1' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'libc++abi-3.9.1-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'cmake-3.11.2-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'libuv-1.20.2-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'installPhase' of the derivation 'apple-framework-ApplicationServices-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'MacOS_SDK-10.10-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'C_INCLUDE_PATH' of the derivation 'python-2.7.15-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'C_INCLUDE_PATH' at /Users/mbauer/nixpkgs/reunification/pkgs/development/interpreters/python/cpython/2.7/default.nix:163:5:
while evaluating 'makeSearchPathOutput' at /Users/mbauer/nixpkgs/reunification/lib/strings.nix:94:42, called from /Users/mbauer/nixpkgs/reunification/pkgs/development/interpreters/python/cpython/2.7/default.nix:163:22:
while evaluating 'makeSearchPath' at /Users/mbauer/nixpkgs/reunification/lib/strings.nix:84:28, called from /Users/mbauer/nixpkgs/reunification/lib/strings.nix:94:48:
while evaluating anonymous function at /Users/mbauer/nixpkgs/reunification/lib/strings.nix:85:32, called from undefined position:
while evaluating the attribute 'buildInputs' of the derivation 'configd-osx-10.8.5-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'installPhase' of the derivation 'IOKit-osx-10.11.6-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'buildInputs' of the derivation 'xnu-osx-10.11.6-aarch64-apple-ios' at /Users/mbauer/nixpkgs/reunification/pkgs/stdenv/generic/make-derivation.nix:170:11:
infinite recursion encountered, at undefined position
```


Need to specify cmake correctly for things to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41900
base-commit: d87845644184f4b64a697af16a4f5accf0d157c2

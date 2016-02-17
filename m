From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] WIP: ghcjs: Build core libraries with nix
Date: Wed, 17 Feb 2016 16:19:53 +0000
Message-ID: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently ghcjs-boot installs these libraries, but picks versions we cannot control and may not like. This puts nixpkgs in charge making it easy to select versions (e.g. booting ghcjs for different LTS package sets). Additionally, I tweaked the haskell infrastructure to better support cross-compilers, with ghcjs the guinea pig. Hashes for ghc package sets should be unchanged.

This is unfinished because currently I can only build libraries. Even once I get all the requisite files in place for building executables, the duplication between my wrapper script and ghcjs-boot and the divergence between my fork and upstream are less than ideal. I hope to work with luite to see what here can be upstreamed.

fixes #10147 #10215

cc @k0001 @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13074
base-commit: c4910af8153a8ef888e2e8e71689ae0bec14acd4

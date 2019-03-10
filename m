From: "Las" <las@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vendor: 0.1.13 -> 0.1.23
Date: Sun, 10 Mar 2019 21:21:31 +0000
Message-ID: <57299.patch.d541bed9e9af@nixpkgs.nixlore.dev>
In-Reply-To: <57299@nixpkgs.nixlore.dev>
References: <57299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57299/commits/d541bed9e9af4b59feaa5dbd35a904c8b5cbe315
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make rustPlatform.buildRustPackage work with crates
making use of newer cargo features, such as renaming crates.
In addition, some old hacks were removed from the default
crate overrides.
---
 .../build-support/rust/cargo-vendor/Cargo.nix |  589 +++
 .../rust/cargo-vendor/cargo-vendor.nix        | 1487 ------
 .../rust/cargo-vendor/crates-io.nix           | 4604 +++++++++++++++++
 .../rust/cargo-vendor/default.nix             |   11 +-
 .../rust/default-crate-overrides.nix          |   14 -
 5 files changed, 5195 insertions(+), 1510 deletions(-)
 create mode 100644 pkgs/build-support/rust/cargo-vendor/Cargo.nix
 delete mode 100644 pkgs/build-support/rust/cargo-vendor/cargo-vendor.nix
 create mode 100644 pkgs/build-support/rust/cargo-vendor/crates-io.nix

[nixlore: this patch is 306680 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/rust/cargo-vendor/Cargo.nix b/pkgs/build-support/rust/cargo-vendor/Cargo.nix
diff --git a/pkgs/build-support/rust/cargo-vendor/cargo-vendor.nix b/pkgs/build-support/rust/cargo-vendor/cargo-vendor.nix
diff --git a/pkgs/build-support/rust/cargo-vendor/crates-io.nix b/pkgs/build-support/rust/cargo-vendor/crates-io.nix
diff --git a/pkgs/build-support/rust/cargo-vendor/default.nix b/pkgs/build-support/rust/cargo-vendor/default.nix
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d541bed9e9af4b59feaa5dbd35a904c8b5cbe315.patch

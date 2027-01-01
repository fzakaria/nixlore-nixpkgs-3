From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: deprecate logLevel
Date: Fri, 01 Jan 2027 14:59:15 +0000
Message-ID: <610182.patch.249c76250c2e@nixpkgs.nixlore.dev>
In-Reply-To: <610182@nixpkgs.nixlore.dev>
References: <610182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610182/commits/249c76250c2e24f19c34c99f84c0bd426e4f956f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logLevel only sets RUST_LOG, which can already be done with
env.RUST_LOG. It dates from 2016, when cargo read RUST_LOG for its own
log output. Cargo has read CARGO_LOG instead since 1.36. No package in
the tree passes logLevel.
---
 doc/release-notes/rl-2705.section.md                   | 2 ++
 pkgs/build-support/rust/build-rust-package/default.nix | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 4e409ee1c0ab..928f8f1ade9f 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -153,6 +153,8 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- `rustPlatform.buildRustPackage`'s `logLevel` argument is deprecated. Set `env.RUST_LOG` instead.
+
 - GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
 
 - `ente-desktop` has been updated to [2.0.0](https://ente.com/blog/photos-desktop-v2/).
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 9342e233121e..fbeae84297a6 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -84,7 +84,8 @@ lib.extendMkDerivation {
         in
         {
           PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
-          ${if logLevel != "" then "RUST_LOG" else null} = logLevel;
+          ${if logLevel != "" then "RUST_LOG" else null} =
+            lib.warn "buildRustPackage: `logLevel` is deprecated, set `env.RUST_LOG` instead" logLevel;
           # Prevent shadowing *_RUSTFLAGS environment variables
           ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
             lib.optionalString isDarwinDebug "-C split-debuginfo=packed "

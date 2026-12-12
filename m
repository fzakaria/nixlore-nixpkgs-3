From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] cargo-nextest: use cargo features to disable dtrace on darwin
Date: Sat, 12 Dec 2026 15:19:41 +0000
Message-ID: <601400.patch.7355488350c7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/7355488350c7d47348730c4f41d7435e5ccfea5b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151941.Rjv8xwVE4M8gpgRBAV1OdReeztO-HbsjSc7T8Bk6lMg@z>

this patch is failing to apply on macos again. it really should've been
made unconditional on staging a while ago, but we can do one better.
in 0.9.125, upstream lets us disable usdt using a cargo feature.
according to upstream, "default-no-update" is the same as "usdt", so on
darwin, just specify no default features and on other platforms, use the
default-no-update feature as before.
---
 .../ca/cargo-nextest/no-dtrace-macos.patch    | 62 -------------------
 pkgs/by-name/ca/cargo-nextest/package.nix     | 10 ++-
 2 files changed, 4 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch

diff --git a/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch b/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch
deleted file mode 100644
index f7142c2156d1..000000000000
--- a/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff --git a/nextest-runner/Cargo.toml b/nextest-runner/Cargo.toml
-index 748f162e4c..2cda438ded 100644
---- a/nextest-runner/Cargo.toml
-+++ b/nextest-runner/Cargo.toml
-@@ -126,7 +126,7 @@
- #
- # Also, usdt 0.6.0 fails to compile on x86_64-apple-darwin, so restrict it to
- # aarch64-apple-darwin.
--[target.'cfg(any(all(target_arch = "x86_64", any(target_os = "linux", target_os = "freebsd", target_os = "illumos")), all(target_arch = "aarch64", any(target_os = "macos", target_os = "freebsd", target_os = "illumos"))))'.dependencies]
-+[target.'cfg(any(all(target_arch = "x86_64", any(target_os = "linux", target_os = "freebsd", target_os = "illumos")), all(target_arch = "aarch64", any(target_os = "freebsd", target_os = "illumos"))))'.dependencies]
- usdt = { version = "0.6.0", optional = true }
- 
- [target.'cfg(windows)'.dependencies]
-diff --git a/nextest-runner/src/usdt.rs b/nextest-runner/src/usdt.rs
-index b0905030a4..a1abbcfdca 100644
---- a/nextest-runner/src/usdt.rs
-+++ b/nextest-runner/src/usdt.rs
-@@ -30,7 +30,7 @@
-         ),
-         all(
-             target_arch = "aarch64",
--            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+            any(target_os = "freebsd", target_os = "illumos")
-         )
-     )
- ))]
-@@ -48,7 +48,7 @@
-         ),
-         all(
-             target_arch = "aarch64",
--            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+            any(target_os = "freebsd", target_os = "illumos")
-         )
-     )
- )))]
-@@ -65,7 +65,7 @@
-         ),
-         all(
-             target_arch = "aarch64",
--            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+            any(target_os = "freebsd", target_os = "illumos")
-         )
-     )
- ))]
-@@ -146,7 +146,7 @@
-         ),
-         all(
-             target_arch = "aarch64",
--            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+            any(target_os = "freebsd", target_os = "illumos")
-         )
-     )
- ))]
-@@ -260,7 +260,7 @@
-         ),
-         all(
-             target_arch = "aarch64",
--            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+            any(target_os = "freebsd", target_os = "illumos")
-         )
-     )
- )))]
diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 1cedff6ff702..6fd688a5c21e 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -18,11 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-dhDHhvUkpuq9rPQNEAlNNLhECn74qAPytWpbduqrNDs=";
   };
 
-  # FIXME: we don't support dtrace probe generation on macOS until we have a dtrace build: https://github.com/NixOS/nixpkgs/pull/392918
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./no-dtrace-macos.patch
-  ];
-
   # Replace nextest-workspace-hack, otherwise we would still depend on aws-lc
   postPatch = ''
     cat > workspace-hack/Cargo.toml <<EOF
@@ -46,10 +41,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "-p"
     "cargo-nextest"
   ];
+
   # Upstream recommends this feature set for distributor builds:
   # https://github.com/nextest-rs/nextest/blob/cargo-nextest-0.9.149/cargo-nextest/Cargo.toml#L63-L65
   buildNoDefaultFeatures = true;
-  buildFeatures = [ "default-no-update" ];
+  # FIXME: we don't support dtrace probe generation on macOS until we have a
+  # dtrace build: https://github.com/NixOS/nixpkgs/pull/392918
+  buildFeatures = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "default-no-update" ];
 
   cargoTestFlags = [
     "-p"

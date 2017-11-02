From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/48] rename defaultCrateOverrides to default-crate-overrides
Date: Thu, 02 Nov 2017 20:08:37 +0000
Message-ID: <31150.patch.bf70097af228@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/bf70097af22831d530adde2057504fb573bd63f2
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 10 ++++++++++
 pkgs/build-support/rust/defaultCrateOverrides.nix   |  6 ------
 pkgs/top-level/all-packages.nix                     |  2 +-
 3 files changed, 11 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/build-support/rust/default-crate-overrides.nix
 delete mode 100644 pkgs/build-support/rust/defaultCrateOverrides.nix

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
new file mode 100644
index 000000000000..c074d46a7f75
--- /dev/null
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -0,0 +1,10 @@
+{ pkgconfig, sqlite, openssl, ... }:
+
+{
+  libsqlite3-sys = attrs: {
+    buildInputs = [ pkgconfig sqlite ];
+  };
+  openssl-sys = attrs: {
+    buildInputs = [ pkgconfig openssl ];
+  };
+}
diff --git a/pkgs/build-support/rust/defaultCrateOverrides.nix b/pkgs/build-support/rust/defaultCrateOverrides.nix
deleted file mode 100644
index 0c6b4d9f9834..000000000000
--- a/pkgs/build-support/rust/defaultCrateOverrides.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ pkgconfig, sqlite, openssl, ... }:
-
-{
-  libsqlite3-sys = attrs: { buildInputs = [ pkgconfig sqlite ] ++ (attrs.buildInputs or []); };
-  openssl-sys = attrs: { buildInputs = [ pkgconfig openssl ] ++ (attrs.buildInputs or []); };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b97a601bd6e..09cb8e511bac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6221,7 +6221,7 @@ with pkgs;
 
   carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_5_0;
 
-  defaultCrateOverrides = callPackage ../build-support/rust/defaultCrateOverrides.nix { };
+  defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
 

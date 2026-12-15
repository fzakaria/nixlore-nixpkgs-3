From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn-berry-fetcher: 1.3.2 -> 1.3.3
Date: Tue, 15 Dec 2026 17:39:11 +0000
Message-ID: <602872.patch.3f042e98aab4@nixpkgs.nixlore.dev>
In-Reply-To: <602872@nixpkgs.nixlore.dev>
References: <602872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602872/commits/3f042e98aab4807d99093171947d9cd8b8fca0cc
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yarn-berry/fetcher/bindgen-0.72.patch  | 11 -----------
 .../yarn-berry/fetcher/yarn-berry-fetcher.nix | 19 +++++--------------
 2 files changed, 5 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch b/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch
deleted file mode 100644
index 3641e40beebc..000000000000
--- a/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -235,5 +235,5 @@
- name = "bindgen"
--version = "0.71.1"
-+version = "0.72.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5f58bf3d7db68cfbac37cfc485a8d711e87e064c3d0fe0435b92f7a407f9d6b3"
-+checksum = "993776b509cfb49c750f11b8f07a46fa23e0a1386ffc01fb1e7d343efc387895"
- dependencies = [
\ No newline at end of file
diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index ec68ca89fcb2..933b4657b6e5 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
 
   libzip,
-  openssl,
+  aws-lc,
   pkg-config,
 
   berryVersion,
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-berry-${toString berryVersion}-fetcher";
-  version = "1.3.2";
+  version = "1.3.3";
 
   __structuredAttrs = true;
 
@@ -22,19 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "yuka";
     repo = "yarn-berry-fetcher";
     tag = finalAttrs.version;
-    hash = "sha256-oOlwhDLrjBMKuDnM4CVqXUi5kEDLs/fz5ktjsDVzPUQ=";
+    hash = "sha256-JZ9FxWWfWIQsbTd62y6HZ33YCQwXtt4q7ZlFYekgM2Q=";
   };
 
-  # Bump lockfile to bindgen 0.72 to fix build with clang 23
-  cargoPatches = [ ./bindgen-0.72.patch ];
-
-  # axfive-libzip pins bindgen to 0.71, allow it to use 0.72
-  postPatch = ''
-    sed -i -e '/^\[build-dependencies.bindgen\]$/{n;s/^version = "0.71"$/version = "0.72"/}' \
-      "$cargoDepsCopy"/source-registry-0/axfive-libzip-sys-*/Cargo.toml
-  '';
-
-  cargoHash = "sha256-PaxS8Y97qhVAsIdohETNEyJ+6F+eOdY1CaiEWTvc34U=";
+  cargoHash = "sha256-5g1s6h6HovmPx1aXL3xMXdi2jLeFRfGS4AjEeqv83A0=";
 
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;
@@ -47,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [
     libzip
-    openssl
+    aws-lc
   ];
 
   meta = {

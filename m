From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn-berry_4-fetcher.yarn-berry-fetcher: fix build with clang 23
Date: Tue, 15 Dec 2026 17:39:10 +0000
Message-ID: <602872.patch.89a221d5e608@nixpkgs.nixlore.dev>
In-Reply-To: <602872@nixpkgs.nixlore.dev>
References: <602872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602872/commits/89a221d5e608071449b1aca151fa272e258496c9
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch | 11 +++++++++++
 .../ya/yarn-berry/fetcher/yarn-berry-fetcher.nix      | 11 ++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch b/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch
new file mode 100644
index 000000000000..3641e40beebc
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/bindgen-0.72.patch
@@ -0,0 +1,11 @@
+diff --git a/Cargo.lock b/Cargo.lock
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -235,5 +235,5 @@
+ name = "bindgen"
+-version = "0.71.1"
++version = "0.72.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5f58bf3d7db68cfbac37cfc485a8d711e87e064c3d0fe0435b92f7a407f9d6b3"
++checksum = "993776b509cfb49c750f11b8f07a46fa23e0a1386ffc01fb1e7d343efc387895"
+ dependencies = [
\ No newline at end of file
diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index e5d700bb7de4..ec68ca89fcb2 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -25,7 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-oOlwhDLrjBMKuDnM4CVqXUi5kEDLs/fz5ktjsDVzPUQ=";
   };
 
-  cargoHash = "sha256-l8zTzr2y8i2ENb8iadIBz59YLmNwfDZcrbUqIUibFqg=";
+  # Bump lockfile to bindgen 0.72 to fix build with clang 23
+  cargoPatches = [ ./bindgen-0.72.patch ];
+
+  # axfive-libzip pins bindgen to 0.71, allow it to use 0.72
+  postPatch = ''
+    sed -i -e '/^\[build-dependencies.bindgen\]$/{n;s/^version = "0.71"$/version = "0.72"/}' \
+      "$cargoDepsCopy"/source-registry-0/axfive-libzip-sys-*/Cargo.toml
+  '';
+
+  cargoHash = "sha256-PaxS8Y97qhVAsIdohETNEyJ+6F+eOdY1CaiEWTvc34U=";
 
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;

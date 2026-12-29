From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphest: 1.9.1 -> 2.6.2
Date: Tue, 29 Dec 2026 01:49:46 +0000
Message-ID: <608773.patch.93997d68860c@nixpkgs.nixlore.dev>
In-Reply-To: <608773@nixpkgs.nixlore.dev>
References: <608773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608773/commits/93997d68860cfbaed3196f8d91e6f746c75ed8ad
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex / gpt-6.3-astra
Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/gr/graphest/dependencies.patch   | 20 +++++--
 .../gr/graphest/disable-auto-update.patch     |  5 +-
 pkgs/by-name/gr/graphest/package.nix          | 55 ++++++++-----------
 3 files changed, 41 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/gr/graphest/dependencies.patch b/pkgs/by-name/gr/graphest/dependencies.patch
index e617240df3c0..de57a5100fba 100644
--- a/pkgs/by-name/gr/graphest/dependencies.patch
+++ b/pkgs/by-name/gr/graphest/dependencies.patch
@@ -1,12 +1,20 @@
+diff --git a/rust/graphest-build/src/lib.rs b/rust/graphest-build/src/lib.rs
+--- a/rust/graphest-build/src/lib.rs
++++ b/rust/graphest-build/src/lib.rs
+@@ -157,3 +157,3 @@
+ /// The directory `to` is created if it does not exist. Symlinks are ignored.
+-fn copy_dir_all<P: AsRef<Path>, Q: AsRef<Path>>(from: P, to: Q) -> io::Result<()> {
++pub fn copy_dir_all<P: AsRef<Path>, Q: AsRef<Path>>(from: P, to: Q) -> io::Result<()> {
+     fs::create_dir_all(&to)?;
 diff --git a/rust/graphest-flint-sys/build.rs b/rust/graphest-flint-sys/build.rs
 index 14c0039..b1b0f6a 100644
 --- a/rust/graphest-flint-sys/build.rs
 +++ b/rust/graphest-flint-sys/build.rs
-@@ -50,6 +50,7 @@ fn load_cache(env: &Environment) {
+@@ -65,6 +65,7 @@ fn main() {
  }
  
  fn build_flint(env: &Environment) {
-+    let _ = copy_dir_all("@flint@", env.out_dir.clone());
++    graphest_build::copy_dir_all("@flint@", &env.out_dir).unwrap();
      if env.lib_dir.join("libflint.a").exists() {
          return;
      }
@@ -14,12 +22,12 @@ diff --git a/rust/graphest-fftw-sys/build.rs b/rust/graphest-fftw-sys/build.rs
 index 2e3247d..a4ac573 100644
 --- a/rust/graphest-fftw-sys/build.rs
 +++ b/rust/graphest-fftw-sys/build.rs
-@@ -53,6 +53,8 @@ fn load_cache(env: &Environment) {
+@@ -65,6 +65,8 @@ fn main() {
  }
  
- fn build(env: &Environment) {
-+    let _ = copy_dir_all("@fftwLib@", env.out_dir.clone());
-+    let _ = copy_dir_all("@fftwDev@", env.out_dir.clone());
+ fn build_fftw(env: &Environment) {
++    graphest_build::copy_dir_all("@fftwLib@", &env.out_dir).unwrap();
++    graphest_build::copy_dir_all("@fftwDev@", &env.out_dir).unwrap();
      if env.lib_dir.join("libfftw3f.a").exists() {
          return;
      }
diff --git a/pkgs/by-name/gr/graphest/disable-auto-update.patch b/pkgs/by-name/gr/graphest/disable-auto-update.patch
index 2a3fbfdc4498..9da14b964ec2 100644
--- a/pkgs/by-name/gr/graphest/disable-auto-update.patch
+++ b/pkgs/by-name/gr/graphest/disable-auto-update.patch
@@ -2,11 +2,12 @@ diff --git a/src/main/main.ts b/src/main/main.ts
 index d9413cc..b49e641 100644
 --- a/src/main/main.ts
 +++ b/src/main/main.ts
-@@ -280,7 +280,6 @@ app.whenReady().then(async () => {
+@@ -320,8 +320,7 @@ app.whenReady().then(async () => {
    }
  
    createMainWindow();
 -  autoUpdater.checkForUpdatesAndNotify();
+   removeStaleOutDirs();
  });
  
- app.on("open-file", (_, path) => {
+ app.on("open-file", (e, path) => {
diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 8544769d0086..67491b149f1b 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphest";
-  version = "1.9.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "unageek";
     repo = "graphest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+F/zAcBbvzdvZ5vNlsGPwEJOi94sK8KbtzmLBj1HqPo=";
+    hash = "sha256-6bNHawzWKKMeeyvsnsfoVnBDxDfrWTw1bS7NNNJnsUU=";
   };
 
   __structuredAttrs = true;
@@ -45,14 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-5PU9iPy6gfesl40piRTw9+QMNf4GSGASYs8ZTLedS7o=";
     })
 
-    # support opening file or url from command line (https://github.com/unageek/graphest/pull/1002)
-    # otherwise the desktop entry is basically useless
-    (fetchpatch {
-      name = "open-file";
-      url = "https://github.com/unageek/graphest/commit/05f2e486a5cdd79d5135057d67c398256dc5019c.patch";
-      hash = "sha256-GkssYkHVps8PeHMX/Fj5uj6r+MLrZcETXtQq4mZcOrQ=";
-    })
-
     ./disable-auto-update.patch
   ];
 
@@ -68,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-VXPmovY1pON38ZPYv1Pf3dzTVDUN9GLetYeaqo2T22Y=";
+    hash = "sha256-tqAHPY+9GPg/XDfl3R5Gk1mdqm5Sn16ZOrFMT+X/JOc=";
   };
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
@@ -91,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe electron} $out/bin/Graphest \
       --add-flags $out/lib/node_modules/graphest \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --inherit-argv0
 
     install -Dm444 build/icon.png $out/share/icons/hicolor/1024x1024/apps/graphest.png
@@ -138,10 +129,26 @@ stdenv.mkDerivation (finalAttrs: {
     fftwFloatStatic = fftwFloat.override {
       withStatic = true;
     };
-    flintStatic = flint.override {
-      withStatic = true;
-      withBlas = true; # Some functions used by Graphest require BLAS
-    };
+    flintStatic =
+      (flint.override {
+        withStatic = true;
+        withBlas = true; # Some functions used by Graphest require BLAS
+      }).overrideAttrs
+        {
+          # Match graphest-flint-sys. FLINT 3.6 lacks the inverse incomplete beta and gamma functions.
+          # Remove after flint is upgraded to 3.7.
+          version = "3.6.0-unstable-2026-12-20";
+          src = fetchFromGitHub {
+            owner = "flintlib";
+            repo = "flint";
+            rev = "e04444e3147165ce78dacdf667f31c336102a844";
+            hash = "sha256-Jw9jLY9nv3SN/DiGZ8eS+jbPO9cPP5inbf+qGFwwCgQ=";
+          };
+          patches = [
+            (finalAttrs.src + "/rust/graphest-flint-sys/patches/elliptic_pi_n_gt_1.patch")
+            (finalAttrs.src + "/rust/graphest-flint-sys/patches/gamma_taylor_propagated_error.patch")
+          ];
+        };
 
     graph = rustPlatform.buildRustPackage {
       pname = "graphest-graph";
@@ -168,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
         blas # needed here because -lblas is added to RUSTFLAGS
       ];
 
-      cargoHash = "sha256-31NgbVP6PoQG8FhhMZy5GolzQTh/qCOY7aTNXxSivdo=";
+      cargoHash = "sha256-I2x0Zwb695BrVqbL3Ara1DZeHgK+4R/2ZNgrfgsZQ28=";
 
       env = {
         RUSTC_BOOTSTRAP = 1; # smallvec: error[E0554]: `#![feature]` may not be used on the stable release channel
@@ -182,20 +189,6 @@ stdenv.mkDerivation (finalAttrs: {
         # see rust/tests/graph.rs; executable path is hardcoded to be in target/release
         ln -s ../${stdenv.targetPlatform.rust.rustcTargetSpec}/release/graph -t target/release
       '';
-      # TODO: These tests fail for unknown reasons.
-      checkFlags = [
-        "--skip=graph_tests::examples::t_564aaa5e88a54895b1851a1f1e5ffa3c"
-        "--skip=graph_tests::examples::t_8c9209237ba04e67a715382c7bcbf5e0"
-        "--skip=graph_tests::examples::t_b0175d3b58ed46158ba72bbd85670fc9"
-        "--skip=graph_tests::examples::t_d2a0e9e88c41406a80a266d78f6dc7a5"
-        "--skip=graph_tests::examples::t_0b3b446edb104b2680bdb05fcdbef602"
-        "--skip=graph_tests::examples::t_0fcfd060295c411d8724a7872c071315"
-        "--skip=graph_tests::examples::t_305f167fd5ba4d0e8b6c5408f01cdab6"
-        "--skip=graph_tests::examples::t_70f11f255fe54073996223eec75840f4"
-        "--skip=graph_tests::implicit::t_7a39ab5463814093913a2ab0ae8ba0bc"
-        "--skip=graph_tests::implicit::t_7f25b9f2bd3746b3ae8f95a82921de2b"
-        "--skip=graph_tests::implicit::t_84a2738be35745da97a9b120c563b4b3"
-      ];
 
       meta = finalAttrs.meta // {
         # See README of https://github.com/unageek/inari:

From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] rust/buildRustPackage: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:59 +0000
Message-ID: <519141.patch.bd0a1ec44224@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/bd0a1ec44224568d8192417409593fb61241009a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 4239fac61b13..1f74116f6371 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -16,19 +16,30 @@
 }:
 
 let
-  getOptionalAttrs =
-    names: attrs: lib.getAttrs (lib.intersectLists names (lib.attrNames attrs)) attrs;
+  inherit (lib)
+    attrNames
+    concatMapStringsSep
+    extendMkDerivation
+    filter
+    getAttrs
+    intersectLists
+    isList
+    optionalString
+    optionals
+    ;
+  allPlatforms = lib.platforms.all;
+  getOptionalAttrs = names: attrs: getAttrs (intersectLists names (attrNames attrs)) attrs;
 
   interpolateString =
     s:
-    if lib.isList s then
-      lib.concatMapStringsSep " " (s: "${s}") (lib.filter (s: s != null) s)
+    if isList s then
+      concatMapStringsSep " " (s: "${s}") (filter (s: s != null) s)
     else if s == null then
       ""
     else
       "${s}";
 in
-lib.extendMkDerivation {
+extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
   excludeDrvArgNames = [
@@ -87,7 +98,7 @@ lib.extendMkDerivation {
           RUST_LOG = logLevel;
           # Prevent shadowing *_RUSTFLAGS environment variables
           ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
-            lib.optionalString isDarwinDebug "-C split-debuginfo=packed "
+            optionalString isDarwinDebug "-C split-debuginfo=packed "
             # Workaround the existing RUSTFLAGS specified as a list.
             + interpolateString (args.RUSTFLAGS or "");
         }
@@ -142,7 +153,7 @@ lib.extendMkDerivation {
 
       nativeBuildInputs =
         nativeBuildInputs
-        ++ lib.optionals auditable [
+        ++ optionals auditable [
           (buildPackages.cargo-auditable-cargo-wrapper.override {
             inherit cargo cargo-auditable;
           })
@@ -156,7 +167,7 @@ lib.extendMkDerivation {
           cargo
         ];
 
-      buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+      buildInputs = buildInputs ++ optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
 
       patches = cargoPatches ++ patches;
 
@@ -173,7 +184,7 @@ lib.extendMkDerivation {
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
         # default to Rust's platforms
-        platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
+        platforms = intersectLists (meta.platforms or allPlatforms) rustc.targetPlatforms;
       };
     };
 }

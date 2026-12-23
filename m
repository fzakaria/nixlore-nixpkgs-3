From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: 2.1.0 -> 2.1.1
Date: Wed, 23 Dec 2026 15:30:11 +0000
Message-ID: <606514.patch.161ff45c9999@nixpkgs.nixlore.dev>
In-Reply-To: <606514@nixpkgs.nixlore.dev>
References: <606514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606514/commits/161ff45c999931bfcd7256ff6f0c38ceb0d56a52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5abda07b0b0ab602fc3786cad8324c2e506e9f5c)
---
 pkgs/by-name/ma/matrix-tuwunel/package.nix           | 12 +++++-------
 pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch |  8 --------
 2 files changed, 5 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index 48324a9347ce..092c3f41c5c6 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -46,8 +46,8 @@ let
             # The commit on the rocksdb fork, tuwunel-changes branch referenced by the upstream
             # tuwunel flake.lock:
             # https://github.com/matrix-construct/tuwunel/blob/main/flake.lock#L557C17-L557C57
-            rev = "d8a89161c6a53e79d61694289d2b78be36e6ca12";
-            hash = "sha256-rNSA2RalASKbbXNQi86eEmIUC8W5YELKUOy0vhEn6Rc=";
+            rev = "f7f884feff406a7258f061a65572153bcdb8b76d";
+            hash = "sha256-Dvla5QdmGdt0GoBrd8GpquH+qANjrNPZAd7ouSQT71k=";
           };
           version = "tuwunel-changes";
           patches = [ ];
@@ -91,13 +91,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-tuwunel";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "matrix-construct";
     repo = "tuwunel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2qhzCXy6b6vc4Tz9GFszX1rxObZ3j7KsSKjY1TNLOvU=";
+    hash = "sha256-Vfb5lGp+AHYOnHyZHemxAmAM8oY0Qv3WkWcZ+uNRlKg=";
   };
 
   # Integration tests require networking. Only run the unit tests.
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bins"
   ];
 
-  cargoHash = "sha256-IaODAYhUSXbp6zMxc2oDtCXvkF6t4Uo20DR/kFuHjQM=";
+  cargoHash = "sha256-7/T2D6PCXLXT38n1gdfGa8RCoq4s6qy4fYuo4XwRh1c=";
 
   nativeBuildInputs = [
     pkg-config
@@ -117,8 +117,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # reduce closure size by not storing a reference to rustc-unwrapped
     # alternative to https://github.com/NixOS/nixpkgs/pull/462394
     ./dont-record-compilation-flags.patch
-    # currently required for compilation with the NixOS rust toolchain
-    ./recursion-limit.patch
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch b/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch
deleted file mode 100644
index 71378c7e7161..000000000000
--- a/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-diff --git a/src/service/mod.rs b/src/service/mod.rs
---- a/src/service/mod.rs
-+++ b/src/service/mod.rs
-@@ -1,3 +1,4 @@
-+#![recursion_limit = "256"]
- #![expect(refining_impl_trait)]
- 
- mod manager;

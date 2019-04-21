From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trivial-builders: add the applyPatches function
Date: Sun, 21 Apr 2019 22:29:03 +0000
Message-ID: <59990.patch.d348190d5652@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990/commits/d348190d5652f94678e0bcb340edc00fe4662172
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applyPatches applies a list of patches to a source directory.
---
 pkgs/build-support/trivial-builders.nix | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e498417adf01..daeb5a66ed71 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -344,4 +344,35 @@ rec {
   # Copy a list of paths to the Nix store.
   copyPathsToStore = builtins.map copyPathToStore;
 
+
+  /* Applies a list of patches to a source directory.
+   *
+   * Examples:
+   *
+   * # Patching nixpkgs:
+   * applyPatches {
+   *   name = "nixpkgs-patched";
+   *   src = pkgs.path;
+   *   patches = [
+   *     (pkgs.fetchpatch {
+   *       url = https://github.com/NixOS/nixpkgs/commit/1f770d20550a413e508e081ddc08464e9d08ba3d.patch;
+   *       sha256 = "1nlzx171y3r3jbk0qhvnl711kmdk57jlq4na8f8bs8wz2pbffymr";
+   *     })
+   *   ];
+   * }
+   */
+  applyPatches =
+      { src
+      , name
+      , patches   ? []
+      , postPatch ? ""
+      , ...
+      } @ args : stdenvNoCC.mkDerivation ({
+    inherit name src patches postPatch;
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+    phases = "unpackPhase patchPhase installPhase";
+    installPhase = "cp -R ./ $out";
+  } // args);
+
 }

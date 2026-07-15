From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart: respect packageRoot in SQLite and XDG source builders
Date: Wed, 15 Jul 2026 04:26:47 +0000
Message-ID: <542066.patch.b8d56989f81b@nixpkgs.nixlore.dev>
In-Reply-To: <542066@nixpkgs.nixlore.dev>
References: <542066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542066/commits/b8d56989f81bf4eda446e49afd63005dcc9a9b8d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (GPT-5.6 Sol)
Assisted-by: Codex (GPT-6.3-Astra)
---
 .../dart/package-source-builders/sqlite3/default.nix   | 10 +++++-----
 .../sqlite3_flutter_libs/default.nix                   |  2 +-
 .../xdg_directories/default.nix                        |  3 ++-
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 0a8b470079a5..c2ee99edc419 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -7,6 +7,8 @@
 }:
 { version, src, ... }:
 let
+  hookDir = lib.escapeShellArg (lib.removePrefix "./" "${src.packageRoot}/lib/src/hook");
+
   sqlcipher =
     let
       system-alias = {
@@ -65,15 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch =
     if lib.versionAtLeast version "3.5.0" then
       ''
-        substituteInPlace lib/src/hook/compile/description.dart \
-          --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
-
-        substituteInPlace lib/src/hook/compile/description.dart \
+        substituteInPlace ${hookDir}/compile/description.dart \
+          --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');" \
           --replace-fail "return fromGitHub(LibraryType.sqlcipher);" "return LookupSystem('sqlcipher');"
       ''
     else
       lib.optionalString (lib.versionAtLeast version "3.2.0") ''
-        substituteInPlace lib/src/hook/description.dart \
+        substituteInPlace ${hookDir}/description.dart \
           --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
       '';
 
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
index 1a25574fe992..1e88690dbd51 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   inherit (src) passthru;
 
   postPatch = lib.optionalString (lib.versionOlder version "0.6.0") ''
-    cp ${./CMakeLists.txt} linux/CMakeLists.txt
+    cp ${./CMakeLists.txt} ${lib.escapeShellArg (lib.removePrefix "./" "${src.packageRoot}/linux/CMakeLists.txt")}
   '';
 
   installPhase = ''
diff --git a/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
index e0bcece7995d..1882d02fbfed 100644
--- a/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   xdg-user-dirs,
 }:
@@ -11,7 +12,7 @@ stdenv.mkDerivation {
   inherit (src) passthru;
 
   postPatch = ''
-    substituteInPlace ./lib/xdg_directories.dart \
+    substituteInPlace ${lib.escapeShellArg src.packageRoot}/lib/xdg_directories.dart \
       --replace-fail "'xdg-user-dir'," "'${xdg-user-dirs}/bin/xdg-user-dir',"
   '';
 

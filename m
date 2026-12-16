From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: fetchgit with url codeberg.org* -> fetchFromCodeberg
Date: Wed, 16 Dec 2026 14:11:12 +0000
Message-ID: <603208.patch.8e205b3bb559@nixpkgs.nixlore.dev>
In-Reply-To: <603208@nixpkgs.nixlore.dev>
References: <603208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603208/commits/8e205b3bb559672439e5ed3c77e1614f06b7bab0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 2fea97a8893f82eefc6af92a13e628c40df0bd72)
---
 pkgs/by-name/gi/git-pages/package.nix | 8 ++++----
 pkgs/by-name/gu/guix/package.nix      | 7 ++++---
 pkgs/by-name/ra/ramfetch/package.nix  | 7 ++++---
 pkgs/by-name/tr/treedome/package.nix  | 7 ++++---
 pkgs/by-name/va/vacask/package.nix    | 7 ++++---
 5 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index f22bd79a58b4..e0726899e7ec 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchgit,
+  fetchFromCodeberg,
   nix-update-script,
   versionCheckHook,
   formats,
@@ -15,9 +15,9 @@ buildGoModule (finalAttrs: {
   version = "0.10.2";
   __structuredAttrs = true;
 
-  # fetchFromCodeberg tries to download tar.gz from codeberg and times out frequently
-  src = fetchgit {
-    url = "https://codeberg.org/git-pages/git-pages.git";
+  src = fetchFromCodeberg {
+    owner = "git-pages";
+    repo = "git-pages";
     tag = "v${finalAttrs.version}";
     hash = "sha256-01X3Dc77Ge5njLIn8l24mq6MW3vp0P8SMo17R1P1g2E=";
   };
diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index fe9d042f5a46..6d8c85efdd84 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromCodeberg,
   graphviz,
   gettext,
   autoreconfHook,
@@ -42,8 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guix";
   version = "1.5.0-unstable-2026-08-23";
 
-  src = fetchgit {
-    url = "https://codeberg.org/guix/guix.git";
+  src = fetchFromCodeberg {
+    owner = "guix";
+    repo = "guix";
     rev = "bf8a5bce1bdbddc2a0097e153ef06210d637e398";
     hash = "sha256-Emd26l9buF1P7Dj14ulT6W6lrNC3PSTY4steU1I7T84=";
   };
diff --git a/pkgs/by-name/ra/ramfetch/package.nix b/pkgs/by-name/ra/ramfetch/package.nix
index eda0928b261d..2f90c3c9a380 100644
--- a/pkgs/by-name/ra/ramfetch/package.nix
+++ b/pkgs/by-name/ra/ramfetch/package.nix
@@ -1,15 +1,16 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromCodeberg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ramfetch";
   version = "1.1.0a";
 
-  src = fetchgit {
-    url = "https://codeberg.org/jahway603/ramfetch.git";
+  src = fetchFromCodeberg {
+    owner = "jahway603";
+    repo = "ramfetch";
     rev = finalAttrs.version;
     hash = "sha256-sUreZ6zm+a1N77OZszjnpS4mmo5wL1dhNGVldJCGoag=";
   };
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index ea12fcd96d43..9fd4b986f777 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -2,7 +2,7 @@
   lib,
   cargo-tauri,
   dbus,
-  fetchgit,
+  fetchFromCodeberg,
   fetchYarnDeps,
   freetype,
   gsettings-desktop-schemas,
@@ -21,8 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "treedome";
   version = "0.6.1";
 
-  src = fetchgit {
-    url = "https://codeberg.org/solver-orgz/treedome";
+  src = fetchFromCodeberg {
+    owner = "solver-orgz";
+    repo = "treedome";
     rev = finalAttrs.version;
     hash = "sha256-qa87pgNHGRhP1G4TEFHYrkiJ9AHWG7PUdgxEF4X9EM8=";
     fetchLFS = true;
diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
index 28eacbb5f028..90052de2b282 100644
--- a/pkgs/by-name/va/vacask/package.nix
+++ b/pkgs/by-name/va/vacask/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromCodeberg,
   nix-update-script,
 
   # build-time
@@ -64,8 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchgit {
-    url = "https://codeberg.org/arpadbuermen/VACASK.git";
+  src = fetchFromCodeberg {
+    owner = "arpadbuermen";
+    repo = "VACASK";
     tag = "_${finalAttrs.version}";
     hash = "sha256-lJLJr6nk3po2T7zzrFmTI+9iEjSYpSSS8haVO+3QDGE=";
   };

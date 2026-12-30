From: "ErrorTeaPot" <codeberg.marina042@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 13:36:05 +0000
Message-ID: <609432.patch.e54d1cd8a35a@nixpkgs.nixlore.dev>
In-Reply-To: <609432@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432/commits/e54d1cd8a35a1d2d1d0c0f8346cc97facd5ef12e
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repare merge commit caused by Github sync fork
---
 pkgs/by-name/se/seamly2d/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 7c767803a6b0..21f8c52430a9 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libsForQt5,
+  qt6Packages,
   addDriverRunpath,
   poppler-utils,
   xvfb-run,
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "seamly2d";
-  version = "2025.8.4.217";
+  version = "2026.12.28.131";
 
   src = fetchFromGitHub {
     owner = "FashionFreedom";
     repo = "Seamly2D";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PaGYpGZJGXPXJdfkS0siXGKxhSSdGCzDxAYdGv/lPvA=";
+    hash = "sha256-cpnFzNr1idbuzEc/WqYjMqsqt5EaCE5pIgDqbDnRxAk=";
   };
 
   buildInputs = [
@@ -32,9 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     addDriverRunpath
     xvfb-run
     fontconfig
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qmake
-    libsForQt5.qttools
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qmake
+    qt6Packages.qttools
   ];
 
   postPatch = ''

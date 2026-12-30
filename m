From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] brutalmaze: add desktop item and app bundle
Date: Wed, 30 Dec 2026 00:03:40 +0000
Message-ID: <609206.patch.322238e750f6@nixpkgs.nixlore.dev>
In-Reply-To: <609206@nixpkgs.nixlore.dev>
References: <609206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609206/commits/322238e750f6fd619bc6e42381c120aa03db2539
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/br/brutalmaze/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index 05f138570e6e..1eeca2838e57 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
+  stdenv,
   fetchFromSourcehut,
   python3Packages,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  makeDesktopItem,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -25,6 +29,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     flit-core_3
   ];
 
+  nativeBuildInputs = [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
   dependencies = with python3Packages; [
     loca
     palace
@@ -33,6 +42,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = false; # there's no test
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "brutalmaze";
+      desktopName = "Brutal Maze";
+      comment = "Minimalist thrilling shoot 'em up game";
+      exec = "brutalmaze";
+      icon = "brutalmaze";
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 docs/source/icon.svg $out/share/icons/hicolor/scalable/apps/brutalmaze.svg
+  '';
+
   meta = {
     description = "Minimalist thrilling shoot 'em up game";
     mainProgram = "brutalmaze";

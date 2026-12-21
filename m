From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] shipments: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:50:59 +0000
Message-ID: <605549.patch.d0b8c4c17b99@nixpkgs.nixlore.dev>
In-Reply-To: <605549@nixpkgs.nixlore.dev>
References: <605549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605549/commits/d0b8c4c17b997a9f91bd393a8f7d3f6ab3e2ebe9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sh/shipments/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shipments/package.nix b/pkgs/by-name/sh/shipments/package.nix
index e8c73b77bf9f..8e7c567fc22d 100644
--- a/pkgs/by-name/sh/shipments/package.nix
+++ b/pkgs/by-name/sh/shipments/package.nix
@@ -13,6 +13,14 @@
   wrapGAppsHook3,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      pygobject3
+      requests
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipments";
   version = "0.3.0";
@@ -24,11 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8wX1s5mPCdMINIQP4m5q5StKqxY6CGBBxIxyQAvU7Pc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     meson
     ninja
     pkg-config
+    pythonEnv # Shebang of shipments from python.find_installation
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -36,12 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     libhandy
-    (python3.withPackages (
-      ps: with ps; [
-        pygobject3
-        requests
-      ]
-    ))
+    pythonEnv
   ];
 
   meta = {

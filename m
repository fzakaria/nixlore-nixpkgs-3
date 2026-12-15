From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.21.0 -> 0.22.0
Date: Tue, 15 Dec 2026 14:26:01 +0000
Message-ID: <602792.patch.2112002447d5@nixpkgs.nixlore.dev>
In-Reply-To: <602792@nixpkgs.nixlore.dev>
References: <602792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602792/commits/2112002447d5eb869d5b73ab6f37839ee006fc45
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index d331b74fcbbd..70e8ec29f7c6 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -17,12 +17,15 @@
   pkg-config,
   rustc,
   sqlite,
+  sysprof,
+  alsa-lib,
+  libglvnd,
   wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.21.0";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -30,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rufin-app";
     repo = "rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p70VUwmU2QfkA3O1OLe4auE3mgAZ0PmFPxnmyg3Jmyc=";
+    hash = "sha256-S/sPoDTqBk3/gjciLC4zOuhtgNlSSG0ht76DoAwyHt0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-MgL/Krdf6BcOpURmBsWaKjBvp1u4ioS1t/s+YgF1THE=";
+    hash = "sha256-kJF8IzxyPRDmDocH+D19gWSERcCErXijQSaKq9vIrkw=";
   };
 
   strictDeps = true;
@@ -53,11 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     aws-lc
+    alsa-lib
     glib
     glib-networking
     gtk4
     libadwaita
+    libglvnd
     sqlite
+    sysprof
   ]
   ++ (with gst_all_1; [
     gstreamer

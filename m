From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gupnp-igd: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 21:49:40 +0000
Message-ID: <602508.patch.39d59005b648@nixpkgs.nixlore.dev>
In-Reply-To: <602508@nixpkgs.nixlore.dev>
References: <602508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602508/commits/39d59005b648df7f4dee2a9bac66709e821ac4b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gupnp-igd/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gupnp-igd/package.nix b/pkgs/by-name/gu/gupnp-igd/package.nix
index 3ba55f2e462d..6763818edaa1 100644
--- a/pkgs/by-name/gu/gupnp-igd/package.nix
+++ b/pkgs/by-name/gu/gupnp-igd/package.nix
@@ -13,6 +13,7 @@
   glib,
   gupnp_1_6,
   gnome,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,9 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     gupnp_1_6
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
-    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
-    "-Dintrospection=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
+    (lib.mesonBool "gtk_doc" (stdenv.buildPlatform == stdenv.hostPlatform))
+    (lib.mesonBool "introspection" (stdenv.buildPlatform == stdenv.hostPlatform))
   ];
 
   # Seems to get stuck sometimes.
@@ -64,12 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
       packageName = "gupnp-igd";
       versionPolicy = "odd-unstable";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library to handle UPnP IGD port mapping";
     homepage = "http://www.gupnp.org/";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "gupnp-igd-${lib.versions.majorMinor finalAttrs.version}" ];
   };
 })

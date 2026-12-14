From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gupnp_1_6: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 21:46:07 +0000
Message-ID: <602506.patch.50662e6103ca@nixpkgs.nixlore.dev>
In-Reply-To: <602506@nixpkgs.nixlore.dev>
References: <602506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602506/commits/50662e6103ca7d393be09cce5f5e0151c576b977
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gupnp_1_6/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/gupnp_1_6/package.nix b/pkgs/by-name/gu/gupnp_1_6/package.nix
index 357eff882818..ce2e9d89321e 100644
--- a/pkgs/by-name/gu/gupnp_1_6/package.nix
+++ b/pkgs/by-name/gu/gupnp_1_6/package.nix
@@ -13,6 +13,7 @@
   libsoup_3,
   libxml2,
   gnome,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,8 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
-    "-Dgtk_doc=true"
+    (lib.mesonBool "gtk_doc" true)
   ];
 
   # On Darwin: Failed to bind socket, Operation not permitted
@@ -67,13 +70,17 @@ stdenv.mkDerivation (finalAttrs: {
       attrPath = "gupnp_1_6";
       packageName = "gupnp";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://www.gupnp.org/";
     description = "Implementation of the UPnP specification";
     mainProgram = "gupnp-binding-tool-1.6";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "gupnp-${lib.versions.majorMinor finalAttrs.version}" ];
   };
 })

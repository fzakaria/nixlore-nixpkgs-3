From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssdp_1_6: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 21:36:20 +0000
Message-ID: <602504.patch.5ab3ab419819@nixpkgs.nixlore.dev>
In-Reply-To: <602504@nixpkgs.nixlore.dev>
References: <602504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602504/commits/5ab3ab4198196cce0b1b8f9336809aab839a9bb3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gssdp_1_6/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gssdp_1_6/package.nix b/pkgs/by-name/gs/gssdp_1_6/package.nix
index 13627a19cfe7..6040ce64ff9d 100644
--- a/pkgs/by-name/gs/gssdp_1_6/package.nix
+++ b/pkgs/by-name/gs/gssdp_1_6/package.nix
@@ -17,6 +17,7 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   buildPackages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,10 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
-    "-Dsniffer=false"
+    (lib.mesonBool "sniffer" false)
     # This packages only has manpages for gssdp-device-sniffer, which we disabled above.
-    "-Dmanpages=false"
+    (lib.mesonBool "manpages" false)
     (lib.mesonBool "gtk_doc" withIntrospection)
     (lib.mesonBool "introspection" withIntrospection)
   ];
@@ -88,14 +91,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       inherit gssdp-tools;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GObject-based API for handling resource discovery and announcement over SSDP";
     homepage = "http://www.gupnp.org/";
     license = lib.licenses.lgpl2Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "gssdp-${lib.versions.majorMinor finalAttrs.version}" ];
   };
 })

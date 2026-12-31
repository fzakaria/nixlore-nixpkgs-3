From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] libnotify: enable structuredAttrs, add pkgConfigModules and test, modernize
Date: Thu, 31 Dec 2026 11:25:29 +0000
Message-ID: <609787.patch.1b6340584e20@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/1b6340584e20326af82ea795d3febc5ca627b084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112529.OXddrKMCTxJ1lCqvmijxInHucOa9GA41_TJXozuo58Y@z>

---
 pkgs/by-name/li/libnotify/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
index 9d71e6d6a59c..27c109d80821 100644
--- a/pkgs/by-name/li/libnotify/package.nix
+++ b/pkgs/by-name/li/libnotify/package.nix
@@ -15,9 +15,10 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   gobject-introspection,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libnotify";
   version = "0.8.9";
 
@@ -28,16 +29,16 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libnotify/${lib.versions.majorMinor version}/libnotify-${version}.tar.xz";
+    url = "mirror://gnome/sources/libnotify/${lib.versions.majorMinor finalAttrs.version}/libnotify-${finalAttrs.version}.tar.xz";
     hash = "sha256-yQa7CEAn6lEvlKYPv8DMjU8X5LTVJb7TcNB6bYcUySM=";
   };
 
   mesonFlags = [
     # disable tests as we don't need to depend on GTK 4
-    "-Dtests=false"
-    "-Ddocbook_docs=disabled"
-    "-Dgtk_doc=false"
-    "-Dintrospection=${if withIntrospection then "enabled" else "disabled"}"
+    (lib.mesonBool "tests" false)
+    (lib.mesonEnable "docbook_docs" false)
+    (lib.mesonBool "gtk_doc" false)
+    (lib.mesonEnable "introspection" withIntrospection)
   ];
 
   strictDeps = true;
@@ -61,11 +62,16 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libnotify";
       versionPolicy = "none";
     };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library that sends desktop notifications to a notification daemon";
     homepage = "https://gitlab.gnome.org/GNOME/libnotify";
@@ -73,5 +79,6 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     mainProgram = "notify-send";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libnotify" ];
   };
-}
+})

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] libqmi: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 15:19:22 +0000
Message-ID: <601400.patch.490ec3a43240@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/490ec3a43240666c62e83fc37670fb4035183649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151922.aUBW_KME3eNTCjf6N3EKby0gDADoh8LnrZDUUGHf2mQ@z>

---
 pkgs/by-name/li/libqmi/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 41196e51aaf6..4db95bc89d4f 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -23,6 +23,7 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withMan ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "mobile-broadband";
     repo = "libqmi";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-bJbNfnKVJuhy/6EJgu5b7t6vxNTex/5heTzMzTzVREw=";
   };
 
@@ -85,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   mesonFlags = [
-    "-Dudevdir=${placeholder "out"}/lib/udev"
+    (lib.mesonOption "udevdir" "${placeholder "out"}/lib/udev")
     (lib.mesonBool "gtk_doc" withIntrospection)
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "man" withMan)
@@ -100,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
       build-aux/qmi-codegen/qmi-codegen
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/libqmi/";
     description = "Modem protocol helper library";
@@ -112,5 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     changelog = "https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/blob/${finalAttrs.version}/NEWS";
+    pkgConfigModules = [ "qmi-glib" ];
   };
 })

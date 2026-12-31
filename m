From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] glib: 2.90.1 -> 2.90.3
Date: Thu, 31 Dec 2026 11:25:21 +0000
Message-ID: <609787.patch.8ea249fa02ba@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/8ea249fa02ba5bb6c4cb6659a33bd7bae5f2b664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112521.eNmEaB_efbt08eq9-Q4UHumzXWMQ5EpfCYeXF_cDrPM@z>

https://gitlab.gnome.org/GNOME/glib/-/compare/2.90.1...2.90.3
---
 pkgs/by-name/gl/glib/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 703d4c6abb46..fb982f941885 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -3,7 +3,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   gettext,
   meson,
   ninja,
@@ -82,7 +81,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib";
-  version = "2.90.1";
+  version = "2.90.3";
 
   outputs = [
     "bin"
@@ -95,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-k8lBqhfV6x1T/oODZfKai05TnCIqJW2XTsjzD8QT45Y=";
+    hash = "sha256-AyEMFpsuXxIv1+EgcMdCP0+/kTnOzeucahHvTUZ3NXQ=";
   };
 
   patches =
@@ -154,16 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
       # and by default meson installs in to $out/share/gdb/auto-load
       # which does not help
       ./gdb_script.patch
-
-      # Fix buffer overflow in `g_unix_socket_address_to_native` causing the
-      # `glib:gdbus-server-auth` test to fail.
-      # Upstream issue: https://gitlab.gnome.org/GNOME/glib/-/work_items/4110
-      # Upstream PR: https://gitlab.gnome.org/GNOME/glib/-/merge_requests/5473
-      (fetchpatch {
-        name = "fix-gdbus-server-auth-test.patch";
-        url = "https://gitlab.gnome.org/GNOME/glib/-/commit/e0eb65127608e7935d6951a540520655e5e7b710.patch";
-        hash = "sha256-I/KY73uBfswdTs5gCIC622enQi/gmUERPPJpLR19Lks=";
-      })
     ];
 
   strictDeps = true;

From: "David Meister" <thedavidmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cleanup contributors and try git-ssb
Date: Sun, 07 Apr 2019 12:23:43 +0000
Message-ID: <59111.patch.fff9b4f71cb0@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111/commits/fff9b4f71cb057187bf3ad4fdbc9075076a2f421
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 5 +++++
 pkgs/applications/social/patchwork/default.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 039da8cbff80..40dca1502477 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4783,6 +4783,11 @@
     github = "the-kenny";
     name = "Moritz Ulrich";
   };
+  thedavidmeister = {
+    email = "thedavidmeister@gmail.com";
+    github = "thedavidmeister";
+    name = "David Meister";
+  };
   theuni = {
     email = "ct@flyingcircus.io";
     github = "ctheune";
diff --git a/pkgs/applications/social/patchwork/default.nix b/pkgs/applications/social/patchwork/default.nix
index 45585b75db45..139df52796fa 100644
--- a/pkgs/applications/social/patchwork/default.nix
+++ b/pkgs/applications/social/patchwork/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook }:
+{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook, nodePackages }:
 
 let
   version = "3.11.6";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
-  buildInputs = [ appimage-run gtk3 gsettings-desktop-schemas gobject-introspection ];
+  buildInputs = [ appimage-run gtk3 gsettings-desktop-schemas gobject-introspection nodePackages.git-ssb ];
 
   unpackPhase = ":";
 

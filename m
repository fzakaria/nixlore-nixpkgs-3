From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] for eclipse use older cairo. With newer cairo Eclipse crashes after selecting a workspace
Date: Sun, 21 Oct 2012 13:27:20 +0000
Message-ID: <167.patch.3d9477304dd1@nixpkgs.nixlore.dev>
In-Reply-To: <167@nixpkgs.nixlore.dev>
References: <167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167/commits/3d9477304dd1f851894faac0e7f2bb6ee9f506d3
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 11 +++++++++++
 pkgs/development/libraries/cairo/default.nix  |  1 +
 pkgs/top-level/all-packages.nix               |  4 +++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index af71e89a4166..ebc63eeabe3c 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -1,12 +1,23 @@
 { stdenv, fetchurl, patchelf, makeDesktopItem, makeWrapper
 , freetype, fontconfig, libX11, libXext, libXrender, zlib
 , glib, gtk, libXtst, jre
+, pkgs, applyGlobalOverrides
 }:
 
 assert stdenv ? glibc;
 
 let
 
+  olderCairoSource = rec {
+    name = "cairo-1.12.2";
+    src = fetchurl {
+      url = "http://cairographics.org/releases/${name}.tar.xz";
+      sha1 = "bc2ee50690575f16dab33af42a2e6cdc6451e3f9";
+    };
+  };
+  p = applyGlobalOverrides (pkgs: { cairo = pkgs.lib.overrideDerivation pkgs.cairo (x: olderCairoSource); } );
+  inherit (p) glib gtk; # only these seem to depend on cairo
+
   buildEclipse =
     { name, src, description }:
 
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index d21f303e7412..b37965f50255 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -15,6 +15,7 @@ assert xcbSupport -> libxcb != null && xcbutil != null;
 stdenv.mkDerivation rec {
   name = "cairo-1.12.4";
 
+  # when updating check Eclipse, maybe the older version there can be removed then
   src = fetchurl {
     url = "http://cairographics.org/releases/${name}.tar.xz";
     sha1 = "f4158981ed01e73c94fb8072074b17feee61a68b";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc3d75db7264..bfaac61416d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6713,7 +6713,9 @@ let
 
   eaglemode = callPackage ../applications/misc/eaglemode { };
 
-  eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse { });
+  eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse {
+    inherit applyGlobalOverrides;
+  });
 
   ed = callPackage ../applications/editors/ed { };
 

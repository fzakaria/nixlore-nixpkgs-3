From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-icon-theme: Fix build with Inkscape 1.0
Date: Wed, 06 May 2020 20:20:59 +0000
Message-ID: <87136.patch.1d5cf8f7374a@nixpkgs.nixlore.dev>
In-Reply-To: <87136@nixpkgs.nixlore.dev>
References: <87136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87136/commits/1d5cf8f7374abb08af2f3b256b7d3faf3c60c89f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By not using Inkscape at all
---
 .../artwork/elementary-icon-theme/default.nix      | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
index 3d448954cca7..aff510580c73 100644
--- a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
+++ b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
@@ -1,12 +1,13 @@
 { stdenv
 , fetchFromGitHub
+, fetchpatch
 , pantheon
 , meson
 , python3
 , ninja
 , hicolor-icon-theme
 , gtk3
-, inkscape
+, librsvg
 , xorg
 }:
 
@@ -23,6 +24,15 @@ stdenv.mkDerivation rec {
     sha256 = "1irkjj8xfpgkl5p56xhqa3w2s98b8lav7d1lxxrabdi87cjv3n33";
   };
 
+  patches = [
+    # Use rsvg-convert to fix the Inkscape 1.0 incompatibility.
+    # https://github.com/elementary/icons/pull/888
+    (fetchpatch {
+      url = "https://github.com/elementary/icons/commit/a4f35525fd0eb9e370fb89fb97e7a5d3f8794241.patch";
+      sha256 = "io2Y8RisRPgSNK8GOvtr/67zYZZq4Yi3SJ10xclrO2o=";
+    })
+  ];
+
   passthru = {
     updateScript = pantheon.updateScript {
       attrPath = "pantheon.${pname}";
@@ -31,7 +41,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     gtk3
-    inkscape
+    librsvg
     meson
     ninja
     python3

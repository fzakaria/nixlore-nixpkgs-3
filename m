From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoc: add missing dependency on sourceHighlight/highlight/pygments
Date: Mon, 23 Sep 2013 19:58:32 +0000
Message-ID: <1003.patch.7ba13e4ebbf5@nixpkgs.nixlore.dev>
In-Reply-To: <1003@nixpkgs.nixlore.dev>
References: <1003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1003/commits/7ba13e4ebbf511867f9b55db208be3bc33490318
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this asciidoc will fail when it tries to highlight source code
listings. It increases the closure size from 255 MiB to 438 MiB though.
---
 pkgs/tools/typesetting/asciidoc/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix             | 3 ++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index 9b5d57f7bfd2..70f28b866b25 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, python
+{ fetchurl, stdenv, python, sourceHighlight, highlight, pygments
 , unzip ? null
 # filters
 , enableDitaaFilter ? false, jre ? null
@@ -140,6 +140,13 @@ stdenv.mkDerivation rec {
 
   preInstall = "mkdir -p $out/etc/vim";
 
+  postInstall = ''
+    sed -e 's|filter="source-highlight|filter="${sourceHighlight}/bin/source-highlight|' \
+        -e 's|filter="highlight|filter="${highlight}/bin/highlight|' \
+        -e 's|filter="pygmentize|filter="${pygments}/bin/pygmentize|' \
+        -i "$out/etc/asciidoc/filters/source/source-highlight-filter.conf"
+  '';
+
   meta = {
     homepage = "http://www.methods.co.nz/asciidoc/";
     description = "ASCII text-based document generation system";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d162c0b7ceaf..c671294d8d39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -563,7 +563,8 @@ let
   mcelog = callPackage ../os-specific/linux/mcelog { };
 
   asciidoc = callPackage ../tools/typesetting/asciidoc {
-    inherit (pythonPackages) matplotlib numpy aafigure recursivePthLoader;
+    inherit (pythonPackages) matplotlib numpy aafigure recursivePthLoader
+                             pygments;
   };
 
   autossh = callPackage ../tools/networking/autossh { };

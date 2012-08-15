From: "Sergey Mironov" <ierton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zathura: fix broken links in meta information
Date: Wed, 15 Aug 2012 09:52:01 +0000
Message-ID: <101.patch.51ccf1f21355@nixpkgs.nixlore.dev>
In-Reply-To: <101@nixpkgs.nixlore.dev>
References: <101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101/commits/51ccf1f21355bbf610679bd035f35b2beb204e16
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix              | 2 +-
 pkgs/applications/misc/zathura/core/default.nix        | 4 ++--
 pkgs/applications/misc/zathura/default.nix             | 2 +-
 pkgs/applications/misc/zathura/djvu/default.nix        | 2 +-
 pkgs/applications/misc/zathura/pdf-poppler/default.nix | 2 +-
 pkgs/applications/misc/zathura/ps/default.nix          | 8 ++++----
 6 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index 074f70448cd2..2fa36b33eb06 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out)";
 
   meta = {
-    homepage = https://pwmt.org/girara/;
+    homepage = http://pwmt.org/projects/girara/;
     description = "User interface library";
     longDescription = ''
       girara is a library that implements a GTK+ based VIM-like user interface
diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 8b23fba5e270..0c58965fc19f 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out)";
 
   meta = {
-    homepage = https://pwmt.org/zathura/;
-	description = "A core component for zathura PDF viewer";
+    homepage = http://pwmt.org/projects/zathura/;
+    description = "A core component for zathura PDF viewer";
     license = "free";
     platforms = stdenv.lib.platforms.linux;
 
diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index 17ce88a82031..b5ba4f9ada75 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -26,7 +26,7 @@ rec {
     builder = ./builder.sh;
 
     meta = {
-      homepage = https://pwmt.org/zathura/;
+      homepage = http://pwmt.org/projects/zathura/;
       description = "A highly customizable and functional PDF viewer";
       longDescription = ''
         Zathura is a highly customizable and functional PDF viewer based on the
diff --git a/pkgs/applications/misc/zathura/djvu/default.nix b/pkgs/applications/misc/zathura/djvu/default.nix
index 9d3ff5da4822..c4656e732364 100644
--- a/pkgs/applications/misc/zathura/djvu/default.nix
+++ b/pkgs/applications/misc/zathura/djvu/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out) PLUGINDIR=$(out)/lib";
 
   meta = {
-    homepage = https://pwmt.org/zathura/;
+    homepage = http://pwmt.org/projects/zathura/;
     description = "A zathura DJVU plugin";
     longDescription = ''
 	  The zathura-djvu plugin adds DjVu support to zathura by using the
diff --git a/pkgs/applications/misc/zathura/pdf-poppler/default.nix b/pkgs/applications/misc/zathura/pdf-poppler/default.nix
index 0d7b4cc830f8..17e00b4e6220 100644
--- a/pkgs/applications/misc/zathura/pdf-poppler/default.nix
+++ b/pkgs/applications/misc/zathura/pdf-poppler/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out) PLUGINDIR=$(out)/lib";
 
   meta = {
-    homepage = https://pwmt.org/zathura/;
+    homepage = http://pwmt.org/projects/zathura/;
     description = "A zathura PDF plugin";
     longDescription = ''
       The zathura-pdf-poppler plugin adds PDF support to zathura by 
diff --git a/pkgs/applications/misc/zathura/ps/default.nix b/pkgs/applications/misc/zathura/ps/default.nix
index 7c733e5380d4..ae9aeee7715e 100644
--- a/pkgs/applications/misc/zathura/ps/default.nix
+++ b/pkgs/applications/misc/zathura/ps/default.nix
@@ -15,12 +15,12 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out) PLUGINDIR=$(out)/lib";
 
   meta = {
-    homepage = https://pwmt.org/zathura/;
+    homepage = http://pwmt.org/projects/zathura/;
     description = "A zathura PS plugin";
     longDescription = ''
-	  The zathura-ps plugin adds PS support to zathura by using the
-	  libspectre library.
-    '';
+      The zathura-ps plugin adds PS support to zathura by using the
+      libspectre library.
+      '';
     license = "free";
     platforms = stdenv.lib.platforms.linux;
   };

From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] correcting for PR comments
Date: Wed, 26 Apr 2017 16:32:37 +0000
Message-ID: <25249.patch.5aeab6cce8a7@nixpkgs.nixlore.dev>
In-Reply-To: <25249@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249/commits/5aeab6cce8a7138991e13a2c979332d6bd9c007d
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 pkgs/applications/graphics/imagej/default.nix | 44 +++++++++++--------
 2 files changed, 27 insertions(+), 18 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d75cbec8d517..f9aea6ca1757 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -574,6 +574,7 @@
   yarr = "Dmitry V. <savraz@gmail.com>";
   yochai = "Yochai <yochai@titat.info>";
   yorickvp = "Yorick van Pelt <yorickvanpelt@gmail.com>";
+  yuriaisaka = "Yuri Aisaka <yuri.aisaka+nix@gmail.com>";
   yurrriq = "Eric Bailey <eric@ericb.me>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zagy = "Christian Zagrodnick <cz@flyingcircus.io>";
diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
index 73eb42d8c074..673361c734e1 100644
--- a/pkgs/applications/graphics/imagej/default.nix
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -1,8 +1,12 @@
-{ stdenv, lib, fetchurl, jre, unzip, makeWrapper }:
+{ stdenv, fetchurl, jre, unzip, makeWrapper }:
 
-rec {
-  imagej = imagej150;
+# Note:
+# - User config dir is hard coded by upstream to $HOME/.imagej on linux systems
+#   and to $HOME/Library/Preferences on macOS.
+#  (The current trend appears to be to use $HOME/.config/imagej
+#    on linux systems, but we here do not attempt to fix it.)
 
+let
   imagej150 = stdenv.mkDerivation rec {
     name = "imagej-${version}";
     version = "150";
@@ -16,25 +20,29 @@ rec {
 
     # JAR files that are intended to be used by other packages
     # should go to $out/share/java.
+    # (Some uses ij.jar as a library not as a standalone program.)
     installPhase = ''
       mkdir -p $out/share/java
+      # Read permisssion suffices for the jar and others.
+      # Simple cp shall clear suid bits, if any.
       cp ij.jar $out/share/java
+      cp -dR luts macros plugins $out/share
       mkdir $out/bin
       makeWrapper ${jre}/bin/java $out/bin/imagej \
-        --add-flags "-cp $out/share/java/ij.jar ij.ImageJ"
+        --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share"
     '';
+    meta = with stdenv.lib; {
+      homepage = https://imagej.nih.gov/ij/;
+      description = "Image processing and analysis in Java";
+      longDescription = ''
+        ImageJ is a public domain Java image processing program
+        inspired by NIH Image for the Macintosh.
+        It runs on any computer with a Java 1.4 or later virtual machine.
+      '';
+      license = licenses.publicDomain;
+      platforms = with platforms; linux ++ darwin;
+      maintainers = with maintainers; [ yuriaisaka ];
+    };
   };
-
-  meta = {
-    homepage = https://imagej.nih.gov/ij/;
-    description = "Image processing and analysis in Java";
-    longDescription = ''
-      ImageJ is a public domain Java image processing program
-      inspired by NIH Image for the Macintosh.
-      It runs on any computer with a Java 1.4 or later virtual machine.
-    '';
-    license = lib.licenses.publicDomain;
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = [ "Yuri Aisaka <yuri.aisaka+nix@gmail.com>" ];
-  };
-}
+in
+  imagej150

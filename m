From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imagej: init at 150
Date: Wed, 26 Apr 2017 16:32:36 +0000
Message-ID: <25249.patch.6b0a9001708e@nixpkgs.nixlore.dev>
In-Reply-To: <25249@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249/commits/6b0a9001708e488dce62465bc1c00c6c2d5ad5b8
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imagej/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/graphics/imagej/default.nix

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
new file mode 100644
index 000000000000..73eb42d8c074
--- /dev/null
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, fetchurl, jre, unzip, makeWrapper }:
+
+rec {
+  imagej = imagej150;
+
+  imagej150 = stdenv.mkDerivation rec {
+    name = "imagej-${version}";
+    version = "150";
+
+    src = fetchurl {
+      url = "http://wsr.imagej.net/distros/cross-platform/ij150.zip";
+      sha256 = "97aba6fc5eb908f5160243aebcdc4965726693cb1353d9c0d71b8f5dd832cb7b";
+    };
+    buildInputs = [ unzip makeWrapper ];
+    inherit jre;
+
+    # JAR files that are intended to be used by other packages
+    # should go to $out/share/java.
+    installPhase = ''
+      mkdir -p $out/share/java
+      cp ij.jar $out/share/java
+      mkdir $out/bin
+      makeWrapper ${jre}/bin/java $out/bin/imagej \
+        --add-flags "-cp $out/share/java/ij.jar ij.ImageJ"
+    '';
+  };
+
+  meta = {
+    homepage = https://imagej.nih.gov/ij/;
+    description = "Image processing and analysis in Java";
+    longDescription = ''
+      ImageJ is a public domain Java image processing program
+      inspired by NIH Image for the Macintosh.
+      It runs on any computer with a Java 1.4 or later virtual machine.
+    '';
+    license = lib.licenses.publicDomain;
+    platforms = with stdenv.lib.platforms; linux;
+    maintainers = [ "Yuri Aisaka <yuri.aisaka+nix@gmail.com>" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45a2eb43278f..1b2de57e4b23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14274,6 +14274,8 @@ with pkgs;
     inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
   };
 
+  imagej = callPackage ../applications/graphics/imagej { };
+
   imagemagick_light = imagemagick.override {
     bzip2 = null;
     zlib = null;

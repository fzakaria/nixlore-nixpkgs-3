From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] (JavaFXSceneBuilder): Init at version 2
Date: Wed, 05 Dec 2018 12:03:45 +0000
Message-ID: <51564.patch.9e3a237181ea@nixpkgs.nixlore.dev>
In-Reply-To: <51564@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564/commits/9e3a237181ea9cc344635be35ddd117fc146daa3
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/javafx-scene-builder/default.nix  | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/editors/javafx-scene-builder/default.nix

diff --git a/pkgs/applications/editors/javafx-scene-builder/default.nix b/pkgs/applications/editors/javafx-scene-builder/default.nix
new file mode 100644
index 000000000000..b15fb834a617
--- /dev/null
+++ b/pkgs/applications/editors/javafx-scene-builder/default.nix
@@ -0,0 +1,69 @@
+{ stdenv, autoPatchelfHook, lib, makeWrapper, requireFile,
+ffmpeg_0_10,
+glib,
+pango,
+cairo,
+freetype,
+fontconfig,
+atk,
+gdk_pixbuf,
+gtk2,
+libxslt,
+libxml2,
+libXtst,
+libXxf86vm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "JavaSceneBuilder";
+  version = "2_0";
+  name = "${pname}-${version}";
+
+  src = requireFile {
+    name = "javafx_scenebuilder-${version}-linux-x64.tar.gz";
+      sha256 = "0b66wxrg9n6i0ysvl4n07kj1d5zqk32vywxrvdn3spykn8pxixj4";
+    message = ''
+      SceneBuilder cannot be downloaded without license acception.
+      1. Download a copy from https://www.oracle.com/technetwork/java/javase/downloads/javafxscenebuilder-1x-archive-2199384.html
+      2. In a shell, execute:
+         nix-prefetch-url file:///path/to/Xcode_7.2.dmg
+     '';
+  };
+
+  buildInputs = [
+    ffmpeg_0_10
+    glib
+    pango
+    cairo
+    freetype
+    fontconfig
+    atk
+    gdk_pixbuf
+    gtk2
+    libxslt
+    libxml2
+    libXtst
+    libXxf86vm autoPatchelfHook];
+
+  unpackPhase = ''
+    tar -xzf ${src}
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv ./JavaFXSceneBuilder2.0/* $out
+    ln -s $out/JavaFXSceneBuilder2.0 $out/bin
+    autoPatchelf $out
+    ls -lar $out
+  '';
+
+
+
+  meta = with lib; {
+    description = "A Visual Layout Tool for JavaFX Applications";
+    homepage = https://www.oracle.com/technetwork/java/javase/downloads/javafxscenebuilder-info-2157684.html;
+    license = licenses.unfree;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.ysndr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff2bf6541547..8c02f81d377e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3528,6 +3528,8 @@ in
 
   jade = callPackage ../tools/text/sgml/jade { };
 
+  javafx-scene-builder = callPackage ../applications/editors/javafx-scene-builder { };
+
   jazzy = callPackage ../development/tools/jazzy { };
 
   jd = callPackage ../development/tools/jd { };

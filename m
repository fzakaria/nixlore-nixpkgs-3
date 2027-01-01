From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imagemagick_light: migrate wrapper to by-name
Date: Fri, 01 Jan 2027 17:19:07 +0000
Message-ID: <610225.patch.e10ec014579a@nixpkgs.nixlore.dev>
In-Reply-To: <610225@nixpkgs.nixlore.dev>
References: <610225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610225/commits/e10ec014579af0e540ed78e55594d0ad9afadb1e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagick_light/package.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 25 ----------------
 2 files changed, 29 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/im/imagemagick_light/package.nix

diff --git a/pkgs/by-name/im/imagemagick_light/package.nix b/pkgs/by-name/im/imagemagick_light/package.nix
new file mode 100644
index 000000000000..797492b27b68
--- /dev/null
+++ b/pkgs/by-name/im/imagemagick_light/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  imagemagick,
+}:
+
+lib.lowPrio (
+  imagemagick.override {
+    bzip2Support = false;
+    zlibSupport = false;
+    libX11Support = false;
+    libXtSupport = false;
+    fontconfigSupport = false;
+    freetypeSupport = false;
+    libraqmSupport = false;
+    libjpegSupport = false;
+    djvulibreSupport = false;
+    lcms2Support = false;
+    openexrSupport = false;
+    libjxlSupport = false;
+    libpngSupport = false;
+    liblqr1Support = false;
+    librsvgSupport = false;
+    libtiffSupport = false;
+    libxml2Support = false;
+    openjpegSupport = false;
+    libwebpSupport = false;
+    libheifSupport = false;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7417a75ee4d..74c3b47eb54d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7896,31 +7896,6 @@ with pkgs;
     subversionSupport = true;
   };
 
-  imagemagick_light = lowPrio (
-    imagemagick.override {
-      bzip2Support = false;
-      zlibSupport = false;
-      libX11Support = false;
-      libXtSupport = false;
-      fontconfigSupport = false;
-      freetypeSupport = false;
-      libraqmSupport = false;
-      libjpegSupport = false;
-      djvulibreSupport = false;
-      lcms2Support = false;
-      openexrSupport = false;
-      libjxlSupport = false;
-      libpngSupport = false;
-      liblqr1Support = false;
-      librsvgSupport = false;
-      libtiffSupport = false;
-      libxml2Support = false;
-      openjpegSupport = false;
-      libwebpSupport = false;
-      libheifSupport = false;
-    }
-  );
-
   img2pdf = with python3Packages; toPythonApplication img2pdf;
 
   inkscape = callPackage ../applications/graphics/inkscape {

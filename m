From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imagemagickBig: migrate wrapper to by-name, update override in paperless-ngx
Date: Fri, 01 Jan 2027 17:19:06 +0000
Message-ID: <610225.patch.a052c571a052@nixpkgs.nixlore.dev>
In-Reply-To: <610225@nixpkgs.nixlore.dev>
References: <610225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610225/commits/a052c571a05266fdf881f440780d989da45a7bb8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagickBig/package.nix | 9 +++++++++
 pkgs/by-name/pa/paperless-ngx/package.nix  | 7 +++++--
 pkgs/top-level/all-packages.nix            | 6 ------
 3 files changed, 14 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/im/imagemagickBig/package.nix

diff --git a/pkgs/by-name/im/imagemagickBig/package.nix b/pkgs/by-name/im/imagemagickBig/package.nix
new file mode 100644
index 000000000000..df0316f3ad56
--- /dev/null
+++ b/pkgs/by-name/im/imagemagickBig/package.nix
@@ -0,0 +1,9 @@
+{
+  imagemagick,
+  lib,
+}:
+lib.lowPrio (
+  imagemagick.override {
+    ghostscriptSupport = true;
+  }
+)
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 779b73491712..25b6c56eaec6 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -9,7 +9,7 @@
   gettext,
   python3Packages,
   ghostscript_headless,
-  imagemagickBig,
+  imagemagick,
   jbig2enc,
   optipng,
   pngquant,
@@ -36,7 +36,10 @@ let
 
   path = lib.makeBinPath [
     ghostscript_headless
-    (imagemagickBig.override { ghostscript = ghostscript_headless; })
+    (imagemagick.override {
+      ghostscriptSupport = true;
+      ghostscript = ghostscript_headless;
+    })
     jbig2enc
     optipng
     pngquant
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49bc955cd5..a7417a75ee4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7921,12 +7921,6 @@ with pkgs;
     }
   );
 
-  imagemagickBig = lowPrio (
-    imagemagick.override {
-      ghostscriptSupport = true;
-    }
-  );
-
   img2pdf = with python3Packages; toPythonApplication img2pdf;
 
   inkscape = callPackage ../applications/graphics/inkscape {

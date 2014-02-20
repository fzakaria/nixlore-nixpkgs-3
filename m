From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libpdf: Add new package
Date: Thu, 20 Feb 2014 14:46:49 +0000
Message-ID: <1798.patch.c8681fd86646@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/c8681fd86646d9f79e716414c1697fbc34778e96
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpdf is a binary plugin distributed with Google Chrome that allows PDFs to be
opened inside the browser.

A big thanks to @PkmX for the original work which this is based off of.

Signed-off-by: PkmX <pkmx.tw@gmail.com>
Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 .../networking/browsers/chromium/libpdf.nix   | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++-
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/browsers/chromium/libpdf.nix

diff --git a/pkgs/applications/networking/browsers/chromium/libpdf.nix b/pkgs/applications/networking/browsers/chromium/libpdf.nix
new file mode 100644
index 000000000000..9763ac73c4b6
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/libpdf.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl
+, channel ? "stable"
+}:
+
+with stdenv.lib;
+
+let
+
+sources = import ./sources.nix;
+
+libpdf = with (builtins.getAttr channel sources);
+stdenv.mkDerivation rec {
+  name = "libpdf-${version}";
+
+  src =
+    if stdenv.system == "x86_64-linux" then
+      fetchurl {
+        url = deb_amd64.url;
+        sha1 = deb_amd64.sha1;
+      }
+    else if stdenv.system == "i686-linux" then
+      fetchurl {
+        url = deb_i386.url;
+        sha1 = deb_i386.sha1;
+      }
+    else throw "libpdf does not support your platform.";
+
+  buildCommand = ''
+    ar xv "$src"
+    tar xvf data.tar.*
+
+    ensureDir $out/lib
+    cp opt/google/chrome*/libpdf.so $out/lib/
+    patchelf --set-rpath "${stdenv.gcc.gcc}/lib:${stdenv.gcc.gcc}/lib64" $out/lib/libpdf.so
+  '';
+
+  meta = {
+    homepage = http://www.google.com/chrome;
+    description = "Binary plugin to open PDFs inside the browser";
+    license = "unfree";
+  };
+};
+
+in {
+  pepperFlags = "'--register-pepper-plugins=${libpdf}/lib/libpdf.so#Chrome PDF Viewer#Portable Document Format;application/pdf;application/x-google-chrome-print-preview-pdf'";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14d700931a05..4f990790963e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5005,6 +5005,8 @@ let
 
   libpcap = callPackage ../development/libraries/libpcap { };
 
+  libpdf = callPackage ../applications/networking/browsers/chromium/libpdf.nix { };
+
   libpipeline = callPackage ../development/libraries/libpipeline { };
 
   libpng = callPackage ../development/libraries/libpng { };
@@ -9216,7 +9218,10 @@ let
   wrapChromium = browser: let
     channel = browser.channel;
     cfg = stdenv.lib.attrByPath [ browser.packageName ] {} config;
-    pepperPlugins = [];
+    pepperPlugins = ([]
+      ++ lib.optional (cfg.enablePepperPDF or false)
+        (libpdf.override { inherit channel; })
+    );
     pepperFlags = toString (map (x: x.pepperFlags) pepperPlugins);
     browserName = browser.packageName;
   in

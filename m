From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pepperflash: Add new package
Date: Thu, 20 Feb 2014 14:46:50 +0000
Message-ID: <1798.patch.fb78188565dc@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/fb78188565dc7aecc92633cc60bea2c36211af93
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pepperflash is the binary Adobe Flash plugin distributed in Google Chrome.

A big thanks to @PkmX for the original work which this is based off of.

Signed-off-by: PkmX <pkmx.tw@gmail.com>
Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 .../browsers/chromium/pepperflash.nix         | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/pepperflash.nix

diff --git a/pkgs/applications/networking/browsers/chromium/pepperflash.nix b/pkgs/applications/networking/browsers/chromium/pepperflash.nix
new file mode 100644
index 000000000000..92be6299ef62
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/pepperflash.nix
@@ -0,0 +1,48 @@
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
+pepperflash = with (builtins.getAttr channel sources);
+stdenv.mkDerivation rec {
+  name = "pepperflash-${version}";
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
+    else throw "pepperflash does not support your platform.";
+
+  buildCommand = ''
+    ar xv "$src"
+    tar xvf data.tar.*
+
+    ensureDir $out/lib
+    cp -r opt/google/chrome*/PepperFlash $out/lib/
+    patchelf --set-rpath "${stdenv.gcc.gcc}/lib:${stdenv.gcc.gcc}/lib64" $out/lib/PepperFlash/*.so
+  '';
+
+  meta = {
+    homepage = http://www.google.com/chrome;
+    description = "Binary Adobe Flash plugin distributed in Google Chrome";
+    license = "unfree";
+  };
+};
+
+versionExpr = ''$(sed -n 's/.*"version": "\(.*\)",.*/\1/p' ${pepperflash}/lib/PepperFlash/manifest.json)'';
+
+in {
+  pepperFlags = "'--ppapi-flash-path=${pepperflash}/lib/PepperFlash/libpepflashplayer.so' '--ppapi-flash-version=${versionExpr}'";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f990790963e..bd00a76710d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8711,6 +8711,8 @@ let
 
   pdftk = callPackage ../tools/typesetting/pdftk { };
 
+  pepperflash = callPackage ../applications/networking/browsers/chromium/pepperflash.nix { };
+
   pianobar = callPackage ../applications/audio/pianobar { };
 
   pianobooster = callPackage ../applications/audio/pianobooster { };
@@ -9221,6 +9223,8 @@ let
     pepperPlugins = ([]
       ++ lib.optional (cfg.enablePepperPDF or false)
         (libpdf.override { inherit channel; })
+      ++ lib.optional (cfg.enablePepperFlash or false)
+        (pepperflash.override { inherit channel; })
     );
     pepperFlags = toString (map (x: x.pepperFlags) pepperPlugins);
     browserName = browser.packageName;

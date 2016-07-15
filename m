From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ucs-fonts: remove use of `wrapFonts`
Date: Fri, 15 Jul 2016 22:02:32 +0000
Message-ID: <16994.patch.303aef7e9ca3@nixpkgs.nixlore.dev>
In-Reply-To: <16994@nixpkgs.nixlore.dev>
References: <16994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16994/commits/303aef7e9ca3be699b45ff9d771d1764b4535865
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up the `ucs-fonts` package. In particular it removes the use
of `wrapFonts`, which depends on `builderDefs`. It also renames the
package attribute from `ucsFonts` to `ucs-fonts` (with the old name
being an alias for the newer).
---
 pkgs/data/fonts/ucs-fonts/default.nix | 62 ++++++++++++++-------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 +-
 3 files changed, 34 insertions(+), 31 deletions(-)

diff --git a/pkgs/data/fonts/ucs-fonts/default.nix b/pkgs/data/fonts/ucs-fonts/default.nix
index bcba39571098..b9af7fad165e 100644
--- a/pkgs/data/fonts/ucs-fonts/default.nix
+++ b/pkgs/data/fonts/ucs-fonts/default.nix
@@ -1,39 +1,41 @@
-{ stdenv, fetchurl, wrapFonts }:
+{ stdenv, fetchurl, mkfontdir, mkfontscale }:
 
-let
+stdenv.mkDerivation rec {
+  name = "ucs-fonts-${version}";
+  version = "20090406";
 
-  srcA = fetchurl {
-    url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts.tar.gz;
-    sha256 = "12hgizg25fzmk10wjl0c88x97h3pg5r9ga122s3y28wixz6x2bvh";
-  };
-  
-  srcB = fetchurl {
-    url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-asian.tar.gz;
-    sha256 = "0ibjy4xpz5j373hsdr8bx99czfpclqmviwwv768j8n7z12z3wa51";
-  };
-  
-  srcC = fetchurl {
-    url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-75dpi100dpi.tar.gz;
-    sha256 = "08vqr8yb636xa1s28vf3pm22dzkia0gisvsi2svqjqh4kk290pzh";
-  };  
+  srcs = [
+    (fetchurl {
+      url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts.tar.gz;
+      sha256 = "12hgizg25fzmk10wjl0c88x97h3pg5r9ga122s3y28wixz6x2bvh";
+    })
+    (fetchurl {
+      url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-asian.tar.gz;
+      sha256 = "0ibjy4xpz5j373hsdr8bx99czfpclqmviwwv768j8n7z12z3wa51";
+    })
+    (fetchurl {
+      url = http://www.cl.cam.ac.uk/~mgk25/download/ucs-fonts-75dpi100dpi.tar.gz;
+      sha256 = "08vqr8yb636xa1s28vf3pm22dzkia0gisvsi2svqjqh4kk290pzh";
+    })
+  ];
+
+  sourceRoot = ".";
+
+  buildInputs = [ mkfontdir mkfontscale ];
 
-in
+  phases = [ "unpackPhase" "installPhase" ];
 
-wrapFonts (stdenv.mkDerivation {
-  name = "ucs-fonts";
-  
-  phases = ["installPhase"];
-  
   installPhase = ''
-    tar xf ${srcA}
-    tar xf ${srcB}
-    tar xf ${srcC}
-    mkdir -p $out/share/fonts/ucs-fonts
-    cp *.bdf $out/share/fonts/ucs-fonts
+    mkdir -p $out/share/fonts
+    cp *.bdf $out/share/fonts
+    cd $out/share/fonts
+    mkfontdir
+    mkfontscale
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Unicode bitmap fonts";
-    maintainers = [stdenv.lib.maintainers.raskin];
+    maintainers = [ maintainers.raskin ];
+    platforms = platforms.all;
   };
-})
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d866d3857626..dd458deb289e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -101,6 +101,7 @@ doNotDisplayTwice rec {
   system_config_printer = system-config-printer;  # added 2016-01-03
   telepathy_qt5 = qt5.telepathy;  # added 2015-12-19
   tftp_hpa = tftp-hpa; # added 2015-04-03
+  ucsFonts = ucs-fonts; # added 2016-07-15
   usb_modeswitch = usb-modeswitch; # added 2016-05-10
   vimbWrapper = vimb; # added 2015-01
   vimprobable2Wrapper = vimprobable2; # added 2015-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 944a1efca5f2..791b9031efae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11996,7 +11996,7 @@ in
 
   ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
 
-  ucsFonts = callPackage ../data/fonts/ucs-fonts { };
+  ucs-fonts = callPackage ../data/fonts/ucs-fonts { };
 
   uni-vga = callPackage ../data/fonts/uni-vga { };
 

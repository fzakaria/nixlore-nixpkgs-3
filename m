From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 03:43:32 +0000
Message-ID: <51161.patch.9e06697303a0@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161/commits/9e06697303a09738ea2619e2c9eeb05443341d8f
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/palemoon/default.nix  | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index fcc653e08f41..15489a6c63c0 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation rec {
   name = "palemoon-${version}";
-  version = "27.9.4";
+  version = "28.2.1";
 
   src = fetchFromGitHub {
     name   = "palemoon-src";
     owner  = "MoonchildProductions";
-    repo   = "Pale-Moon";
-    rev    = version + "_Release";
-    sha256 = "0ir5gzhw98gfn15x58g1fwi11jd7gysvacqxg1v0jdjhgdl4m5sx";
+    repo   = "UXP";
+    rev    = "PM" + version + "_Release";
+    sha256 = "0jcp5imiar88r72kspwjynbl0r3v90knyszagjydkrx9g58lkpzr";
   };
 
   desktopItem = makeDesktopItem {
@@ -59,19 +59,30 @@ stdenv.mkDerivation rec {
     mkdir -p $MOZBUILD_STATE_PATH $builddir
     echo > $MOZ_CONFIG "
     . $src/build/mozconfig.common
+    mk_add_options AUTOCLOBBER=1
     ac_add_options --prefix=$out
-    ac_add_options --with-pthreads
-    ac_add_options --enable-application=browser
-    ac_add_options --enable-official-branding
+    ac_add_options --enable-application=palemoon
+
     ac_add_options --enable-optimize="-O2"
-    ac_add_options --enable-release
-    ac_add_options --enable-devtools
+
+    ac_add_options --enable-official-branding
+    export MOZILLA_OFFICIAL=1
+
+    ac_add_options --enable-default-toolkit=cairo-gtk2
     ac_add_options --enable-jemalloc
-    ac_add_options --enable-shared-js
     ac_add_options --enable-strip
+    ac_add_options --with-pthreads
+
     ac_add_options --disable-tests
-    ac_add_options --disable-installer
-    ac_add_options --disable-updaters
+    ac_add_options --disable-eme
+    ac_add_options --disable-parental-controls
+    ac_add_options --disable-accessibility
+    ac_add_options --disable-webrtc
+    ac_add_options --disable-gamepad
+    ac_add_options --disable-necko-wifi
+    ac_add_options --disable-updater
+
+    ac_add_options --x-libraries=/usr/lib
     "
   '';
 

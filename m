From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] firefox: 62.0.3 -> 63.0
Date: Thu, 25 Oct 2018 09:07:29 +0000
Message-ID: <49096.patch.caf1a09c8ced@nixpkgs.nixlore.dev>
In-Reply-To: <49096@nixpkgs.nixlore.dev>
References: <49096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49096/commits/caf1a09c8ced713547503abfc22c03b3ede5476c
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix     | 18 ++++++++++++++----
 .../networking/browsers/firefox/packages.nix   |  4 ++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 20ef19f0b556..7cb6854c4b56 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -9,7 +9,8 @@
 , yasm, libGLU_combined, sqlite, unzip, makeWrapper
 , hunspell, libevent, libstartup_notification, libvpx
 , cairo, icu, libpng, jemalloc, glib
-, autoconf213, which, gnused, cargo, rustc, llvmPackages
+, autoconf213, which, gnused, cargo, rustc, rust_1_29, llvmPackages
+, rust-cbindgen, nodejs-8_x
 , debugBuild ? false
 
 ### optionals
@@ -96,7 +97,11 @@ stdenv.mkDerivation (rec {
   NIX_CFLAGS_COMPILE = "-I${nspr.dev}/include/nspr -I${nss.dev}/include/nss -I${glib.dev}/include/gio-unix-2.0";
 
   nativeBuildInputs =
-    [ autoconf213 which gnused pkgconfig perl python2 cargo rustc ]
+    [ autoconf213 which gnused pkgconfig perl python2 ]
+    # >= 63 requires at least rust version 1.28 and a matching cargo version
+    ++ (if lib.versionAtLeast version "63" then [
+      rust_1_29.rustc rust_1_29.cargo rust-cbindgen nodejs-8_x
+    ] else [rustc cargo])
     ++ lib.optional gtk3Support wrapGAppsHook ++ extraNativeBuildInputs;
 
   preConfigure = ''
@@ -160,8 +165,9 @@ stdenv.mkDerivation (rec {
     "--enable-webrender=build"
   ]
 
-  # TorBrowser patches these
-  ++ lib.optionals (!isTorBrowserLike) [
+  # TorBrowser patches these and for version <63.0 we still use our own nss &
+  # nspr, for newer ones we do just use whatever firefox ships
+  ++ lib.optionals (!isTorBrowserLike && (lib.versionOlder version "63")) [
     "--with-system-nss"
     "--with-system-nspr"
   ]
@@ -197,6 +203,10 @@ stdenv.mkDerivation (rec {
   ++ lib.optional enableOfficialBranding "--enable-official-branding"
   ++ extraConfigureFlags;
 
+  postPatch = lib.optionalString (lib.versionAtLeast version "63.0" && !isTorBrowserLike) ''
+    substituteInPlace third_party/prio/prio/rand.c --replace 'nspr/prinit.h' 'prinit.h'
+  '';
+
   # Before 58 we have to run `make -f client.mk configure-files` at
   # the top level, and then run `./configure` in the obj-* dir (see
   # above), but in 58 we have to instead run `./mach configure` at the
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index e8887504ec14..2e7c74c7d910 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -20,10 +20,10 @@ rec {
 
   firefox = common rec {
     pname = "firefox";
-    version = "62.0.3";
+    version = "63.0";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "0kvb664s47bmmdq2ppjsnyqy8yaiig1xj81r25s36c3i8igfq3zxvws10k2dlmmmrwyc5k4g9i9imgkxj7r3xwwqxc72dl429wvfys8";
+      sha512 = "095nn50g72l4ihbv26qqqs2jg4ahnmd54vxvm7nxwrnkx901aji7pph6c91zfpf7df26ib1b0pqyir9vsac40sdxc8yrzm6d0lyl1m2";
     };
 
     patches = nixpkgsPatches ++ [

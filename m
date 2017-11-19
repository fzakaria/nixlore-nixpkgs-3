From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] wip: fix sdks for firefox
Date: Sun, 19 Nov 2017 00:29:30 +0000
Message-ID: <31809.patch.99f4b3f1e5ed@nixpkgs.nixlore.dev>
In-Reply-To: <31809@nixpkgs.nixlore.dev>
References: <31809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31809/commits/99f4b3f1e5edb522e37caecea407bb0fe8cd4055
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    | 20 ++++++++++++++++---
 pkgs/development/tools/xcbuild/platform.nix   |  1 +
 pkgs/development/tools/xcbuild/wrapper.nix    |  2 ++
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 9b7dcfd39a79..c15339f45070 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -46,6 +46,8 @@
 , enableOfficialBranding ? isTorBrowserLike
 
 , gcc
+
+, darwin, xcbuild
 }:
 
 assert stdenv.cc ? libc && stdenv.cc.libc != null;
@@ -61,6 +63,12 @@ stdenv.mkDerivation (rec {
 
   inherit src patches meta;
 
+  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
+    # See NixOS/nixpkgs#27370
+    substituteInPlace build/moz.configure/rust.configure \
+      --replace staticlib cdylib
+  '';
+
   buildInputs = [
     gtk2 perl zip libIDL libjpeg zlib bzip2
     dbus dbus_glib pango freetype fontconfig xorg.libXi
@@ -77,7 +85,10 @@ stdenv.mkDerivation (rec {
   ++ lib.optional  pulseaudioSupport libpulseaudio # only headers are needed
   ++ lib.optionals ffmpegSupport [ gstreamer gst-plugins-base ]
   ++ lib.optional  gtk3Support gtk3
-  ++ lib.optional  gssSupport kerberos;
+  ++ lib.optional  gssSupport kerberos
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreMedia xcbuild ]);
+
+  dontUseXcbuild = true;
 
   NIX_CFLAGS_COMPILE = "-I${nspr.dev}/include/nspr -I${nss.dev}/include/nss";
 
@@ -111,7 +122,6 @@ stdenv.mkDerivation (rec {
 
   configureFlags = [
     "--enable-application=browser"
-    "--with-system-jpeg"
     "--with-system-zlib"
     "--with-system-bz2"
     "--with-system-libevent"
@@ -133,10 +143,14 @@ stdenv.mkDerivation (rec {
     "--disable-gconf"
     "--enable-default-toolkit=${toolkit}"
   ]
+  # Firefox doesn't like the libjpeg built on Darwin
+  ++ lib.optionals (!stdenv.isDarwin) [
+    "--with-system-jpeg"
+  ]
   ++ lib.optionals (stdenv.lib.versionAtLeast version "56" && !stdenv.hostPlatform.isi686) [
     # on i686-linux: --with-libclang-path is not available in this configuration
     "--with-libclang-path=${llvmPackages.clang-unwrapped}/lib"
-    "--with-clang-path=${llvmPackages.clang}/binxbe/clang"
+    "--with-clang-path=${llvmPackages.clang}/bin/clang"
   ]
 
   # TorBrowser patches these
diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
index d0836daf6135..ed326dcbb132 100644
--- a/pkgs/development/tools/xcbuild/platform.nix
+++ b/pkgs/development/tools/xcbuild/platform.nix
@@ -281,5 +281,6 @@ stdenv.mkDerivation {
     mkdir -p $out/Developer/SDKs/
     cd $out/Developer/SDKs/
     cp -r ${sdk} ${sdk.name}
+    ln -s ${sdk.name} MacOSX10.10.sdk
   '';
 }
diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 2f6b42e7a00e..9e92aec498db 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation {
     mkdir -p $out/Toolchains/
     ln -s ${toolchain} $out/Toolchains/nixpkgs.xctoolchain
 
+    ln -s ${platform}/Developer/SDKs $out/SDKs
+
     wrapProgram $out/bin/xcodebuild \
       --add-flags "-xcconfig ${xcconfig}" \
       --add-flags "DERIVED_DATA_DIR=." \

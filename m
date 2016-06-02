From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv: mpvWithScripts script integration function
Date: Thu, 02 Jun 2016 18:15:41 +0000
Message-ID: <15936.patch.7510444ec69b@nixpkgs.nixlore.dev>
In-Reply-To: <15936@nixpkgs.nixlore.dev>
References: <15936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15936/commits/7510444ec69b03486195847e117170997b9766c1
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripts for mpv are lua files that modify its behaviour.
Some of them require that mpv is built with certain features enabled,
e.g. the convert script in this commit requires encoding support.

The new function mpvWithScripts handles setting up scripts with their
mpv options.
---
 pkgs/applications/video/mpv/default.nix       | 13 +++++++--
 .../video/mpv/scripts/convert.nix             |  2 ++
 .../video/mpv/scripts/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/video/mpv/scripts/default.nix

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index bd1af2ce29a0..bd96563a483c 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -21,9 +21,12 @@
 # for Youtube support
 , youtubeSupport ? true, youtube-dl ? null
 , cacaSupport ? true, libcaca ? null
+, encodingSupport ? true
 , vaapiSupport ? false, libva ? null
 , waylandSupport ? false, wayland ? null, libxkbcommon ? null
 # scripts you want to be loaded by default
+# USE mpvWithScripts INSTEAD
+# TODO patch out
 , scripts ? []
 }:
 
@@ -82,8 +85,9 @@ stdenv.mkDerivation rec {
     "--enable-manpage-build"
     "--disable-build-date" # Purity
     "--enable-zsh-comp"
-  ] ++ optional vaapiSupport "--enable-vaapi"
-  ++ optional waylandSupport "--enable-wayland";
+  ] ++ optional vaapiSupport  "--enable-vaapi"
+  ++ optional waylandSupport  "--enable-wayland"
+  ++ optional encodingSupport "--enable-encoding";
 
   configurePhase = ''
     python ${waf} configure --prefix=$out $configureFlags
@@ -92,6 +96,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ docutils makeWrapper perl pkgconfig python which ];
 
   buildInputs = [
+    # TODO: Make sure ffmpeg definitely compiles with the right flags.
+    # From the readme:
+    #   - libx264/libmp3lame/libfdk-aac if you want to use encoding (has to be
+    #     explicitly enabled when compiling ffmpeg)
+    # See also https://github.com/NixOS/nixpkgs/issues/15930
     ffmpeg freetype libass libpthreadstubs lua lua5_sockets libuchardet rubberband
   ] ++ optionals x11Support [ libX11 libXext mesa libXxf86vm ]
     ++ optional alsaSupport alsaLib
diff --git a/pkgs/applications/video/mpv/scripts/convert.nix b/pkgs/applications/video/mpv/scripts/convert.nix
index 8dc2fc037e6d..2eaa565d8fbc 100644
--- a/pkgs/applications/video/mpv/scripts/convert.nix
+++ b/pkgs/applications/video/mpv/scripts/convert.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation {
     sha256 = "13m7l4sy2r8jv2sfrb3vvqvnim4a9ilnv28q5drlg09v298z3mck";
   };
 
+  passthru.features = { encodingSupport = true; };
+
   patches = [ ./convert.patch ];
 
   postPatch =
diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
new file mode 100644
index 000000000000..dfd2a6bf6349
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -0,0 +1,29 @@
+{ lib, mpv }:
+with lib;
+
+# Function that creates an mpv with scripts enabled.
+# A script is a derivation that evaluates to derivation
+# which is a lua file with a name ending on .lua
+# (otherwise it is ignored by mpv (which is a bug TODO))
+# Additionally, a script can specify that it needs options
+# of the mpv package enabled by declaring them in
+# passthru.features, e.g.
+# passthru.features = { youtubeSupport = true; };
+scripts:
+
+  assert isList scripts;
+  assert all (s: s.passthru ? features
+                 && all isBool (attrValues s.passthru.features)
+             ) scripts;
+
+  let features = foldAttrs
+                   (a: b: a||b)
+                   false
+                   (map (s: s.passthru.features) scripts);
+
+  in mpv.override (
+       { scripts = scripts; }
+       // features
+     )
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 061ee0f550c4..93b18c09ee7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13482,6 +13482,8 @@ in
     vaapiSupport = config.mpv.vaapiSupport or false;
   };
 
+  mpvWithScripts = callPackage ../applications/video/mpv/scripts {};
+
   mpvScripts = {
     convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
   };

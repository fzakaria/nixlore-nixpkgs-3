From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] update gst plugin path to match any gstreamer version.
Date: Fri, 01 Mar 2013 22:42:12 +0000
Message-ID: <350.patch.be72215400c5@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/be72215400c5f8e1a4394762f4c2b1b8e392cb12
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/default.nix                  | 4 ++--
 pkgs/applications/audio/mopidy/git.nix                      | 4 ++--
 pkgs/applications/video/gnash/default.nix                   | 6 +++---
 .../development/libraries/gstreamer/gstreamer/setup-hook.sh | 5 +++--
 .../libraries/phonon-backend-gstreamer/default.nix          | 4 ++--
 5 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 517735989348..527473fc636d 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -28,8 +28,8 @@ pythonPackages.buildPythonPackage rec {
   postInstall = ''
     for p in $out/bin/mopidy $out/bin/mopidy-scan; do
       wrapProgram $p \
-        --prefix GST_PLUGIN_PATH : ${gst_plugins_good}/lib/gstreamer-1.0 \
-        --prefix GST_PLUGIN_PATH : ${gst_plugins_base}/lib/gstreamer-1.0
+        --prefix GST_PLUGIN_PATH : ${gst_plugins_good}/lib/gstreamer-* \
+        --prefix GST_PLUGIN_PATH : ${gst_plugins_base}/lib/gstreamer-*
     done
   '';
 
diff --git a/pkgs/applications/audio/mopidy/git.nix b/pkgs/applications/audio/mopidy/git.nix
index 247f3f7da136..627253cbba88 100644
--- a/pkgs/applications/audio/mopidy/git.nix
+++ b/pkgs/applications/audio/mopidy/git.nix
@@ -28,8 +28,8 @@ pythonPackages.buildPythonPackage rec {
   postInstall = ''
     for p in $out/bin/mopidy $out/bin/mopidy-scan; do
       wrapProgram $p \
-        --prefix GST_PLUGIN_PATH : ${gst_plugins_good}/lib/gstreamer-1.0 \
-        --prefix GST_PLUGIN_PATH : ${gst_plugins_base}/lib/gstreamer-1.0
+        --prefix GST_PLUGIN_PATH : ${gst_plugins_good}/lib/gstreamer-* \
+        --prefix GST_PLUGIN_PATH : ${gst_plugins_base}/lib/gstreamer-*
     done
   '';
 
diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index 0802d7aa5b20..7486d1db0aae 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -65,9 +65,9 @@ stdenv.mkDerivation rec {
          --enable-gui=gtk"
 
        # In `libmedia', Gnash compiles with "-I$gst_plugins_base/include",
-       # whereas it really needs "-I$gst_plugins_base/include/gstreamer-1.0".
+       # whereas it really needs "-I$gst_plugins_base/include/gstreamer-*".
        # Work around this using GCC's $CPATH variable.
-       export CPATH="${gst_plugins_base}/include/gstreamer-1.0:${gst_plugins_good}/include/gstreamer-1.0"
+       export CPATH="${gst_plugins_base}/include/gstreamer-*:${gst_plugins_good}/include/gstreamer-*"
        echo "\$CPATH set to \`$CPATH'"
 
        echo "\$GST_PLUGIN_PATH set to \`$GST_PLUGIN_PATH'"
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     do
       wrapProgram "$prog" --prefix                                            \
         GST_PLUGIN_PATH ":"                                                     \
-        "${gst_plugins_base}/lib/gstreamer-1.0:${gst_plugins_good}/lib/gstreamer-1.0:${gst_libav}/lib/gstreamer-1.0"
+        "${gst_plugins_base}/lib/gstreamer-*:${gst_plugins_good}/lib/gstreamer-*:${gst_libav}/lib/gstreamer-*"
     done
   '';
 
diff --git a/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
index cdd918201eda..e81a4ea1532f 100644
--- a/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
+++ b/pkgs/development/libraries/gstreamer/gstreamer/setup-hook.sh
@@ -1,7 +1,8 @@
 addGstreamerLibPath () {
-    if test -d "$1/lib/gstreamer-1.0"
+    # 
+    if test -d "$1/lib/gstreamer-*"
     then
-        export GST_PLUGIN_PATH="${GST_PLUGIN_PATH}${GST_PLUGIN_PATH:+:}$1/lib/gstreamer-1.0"
+        export GST_PLUGIN_PATH="${GST_PLUGIN_PATH}${GST_PLUGIN_PATH:+:}$1/lib/gstreamer-*"
     fi
 }
 
diff --git a/pkgs/development/libraries/phonon-backend-gstreamer/default.nix b/pkgs/development/libraries/phonon-backend-gstreamer/default.nix
index b2677eb1e7a5..81b77fb70f86 100644
--- a/pkgs/development/libraries/phonon-backend-gstreamer/default.nix
+++ b/pkgs/development/libraries/phonon-backend-gstreamer/default.nix
@@ -2,7 +2,7 @@
 , gst_plugins_base }:
 
 let
-  version = "4.6.0";
+  version = "4.6.3";
   pname = "phonon-backend-gstreamer";
 in
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://kde/stable/phonon/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "0bwkd1dmj8p4m5xindh6ixfvifq36qmvfn246vx22syqfl6f1m2v";
+    sha256 = "0n5ggap1xzspq8x1j9bvnf7wqqh5495sysri7zyg42g32gqp7qjm";
   };
 
   buildInputs = [ phonon qt4 gstreamer gst_plugins_base ];

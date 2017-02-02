From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine-qt5: init at 1.3.1 (20170708)
Date: Thu, 02 Feb 2017 10:26:17 +0000
Message-ID: <22366.patch.bb05ca03c903@nixpkgs.nixlore.dev>
In-Reply-To: <22366@nixpkgs.nixlore.dev>
References: <22366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22366/commits/bb05ca03c903f802bd7bdb009adc4c9246e6c6cf
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update 1.2.3 -> 1.3.1 for the qt4 version.

Currently crashes when trying to play any file which I guess is related to gstreamer.
---
 .../clementine-1.2.1-include-paths.patch      |  14 --
 .../clementine-dbus-namespace.patch           |  36 -----
 .../clementine/clementine-spotify-blob.patch  |  40 ++---
 .../applications/audio/clementine/default.nix | 146 +++++++++++-------
 pkgs/top-level/all-packages.nix               |  10 +-
 5 files changed, 117 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/applications/audio/clementine/clementine-1.2.1-include-paths.patch
 delete mode 100644 pkgs/applications/audio/clementine/clementine-dbus-namespace.patch

diff --git a/pkgs/applications/audio/clementine/clementine-1.2.1-include-paths.patch b/pkgs/applications/audio/clementine/clementine-1.2.1-include-paths.patch
deleted file mode 100644
index 4c17846b99df..000000000000
--- a/pkgs/applications/audio/clementine/clementine-1.2.1-include-paths.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff -ur clementine-1.2.1-a/CMakeLists.txt clementine-1.2.1-b/CMakeLists.txt
---- clementine-1.2.1-a/CMakeLists.txt	2013-11-25 15:16:24.000000000 -0600
-+++ clementine-1.2.1-b/CMakeLists.txt	2013-12-30 17:01:48.470011058 -0600
-@@ -158,6 +158,10 @@
- include_directories(${TAGLIB_INCLUDE_DIRS})
- include_directories(${QJSON_INCLUDE_DIRS})
- include_directories(${GSTREAMER_INCLUDE_DIRS})
-+include_directories(${GSTREAMER_APP_INCLUDE_DIRS})
-+include_directories(${GSTREAMER_BASE_INCLUDE_DIRS})
-+include_directories(${GSTREAMER_CDDA_INCLUDE_DIRS})
-+include_directories(${GSTREAMER_TAG_INCLUDE_DIRS})
- include_directories(${GLIB_INCLUDE_DIRS})
- include_directories(${GLIBCONFIG_INCLUDE_DIRS})
- include_directories(${LIBXML_INCLUDE_DIRS})
diff --git a/pkgs/applications/audio/clementine/clementine-dbus-namespace.patch b/pkgs/applications/audio/clementine/clementine-dbus-namespace.patch
deleted file mode 100644
index 2240debd0e4a..000000000000
--- a/pkgs/applications/audio/clementine/clementine-dbus-namespace.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From ec580cb815c16ec1ab43a469d5af7d51d8d03082 Mon Sep 17 00:00:00 2001
-From: Chocobozzz <florian.chocobo@gmail.com>
-Date: Wed, 16 Jul 2014 15:57:25 +0200
-Subject: [PATCH] No namespaces for DBus interfaces. Fixes #4401
-
----
- src/CMakeLists.txt | 9 ++++-----
- 1 file changed, 4 insertions(+), 5 deletions(-)
-
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 650fa74..775b0a5 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -892,11 +892,6 @@ optional_source(LINUX SOURCES widgets/osd_x11.cpp)
- if(HAVE_DBUS)
-   file(MAKE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/dbus)
- 
--  # Hack to get it to generate interfaces without namespaces - required
--  # because otherwise org::freedesktop::UDisks and
--  # org::freedesktop::UDisks::Device conflict.
--  list(APPEND QT_DBUSXML2CPP_EXECUTABLE -N)
--
-   # MPRIS DBUS interfaces
-   qt4_add_dbus_adaptor(SOURCES
-       dbus/org.freedesktop.MediaPlayer.player.xml
-@@ -964,6 +959,10 @@ if(HAVE_DBUS)
- 
-   # DeviceKit DBUS interfaces
-   if(HAVE_DEVICEKIT)
-+    set_source_files_properties(dbus/org.freedesktop.UDisks.xml
-+        PROPERTIES NO_NAMESPACE dbus/udisks)
-+    set_source_files_properties(dbus/org.freedesktop.UDisks.Device.xml
-+        PROPERTIES NO_NAMESPACE dbus/udisksdevice)
-     qt4_add_dbus_interface(SOURCES
-         dbus/org.freedesktop.UDisks.xml
-         dbus/udisks)
diff --git a/pkgs/applications/audio/clementine/clementine-spotify-blob.patch b/pkgs/applications/audio/clementine/clementine-spotify-blob.patch
index d41720c90215..31053416fb00 100644
--- a/pkgs/applications/audio/clementine/clementine-spotify-blob.patch
+++ b/pkgs/applications/audio/clementine/clementine-spotify-blob.patch
@@ -1,25 +1,19 @@
-From d9ebe7ec09a48b1ea505ccc33686b72642f083f4 Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Mon, 4 May 2015 19:59:38 -0500
-Subject: [PATCH] Runtime selection of Spotify blob
-
----
- src/internet/spotifyservice.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/internet/spotifyservice.cpp b/src/internet/spotifyservice.cpp
-index 543744e..d987a36 100644
---- a/src/internet/spotifyservice.cpp
-+++ b/src/internet/spotifyservice.cpp
-@@ -65,7 +65,7 @@ SpotifyService::SpotifyService(Application* app, InternetModel* parent)
-   system_blob_path_ = QCoreApplication::applicationDirPath() +
-       "/../PlugIns/clementine-spotifyblob";
- #else
+diff --git a/src/internet/spotify/spotifyservice.cpp b/src/internet/spotify/spotifyservice.cpp
+index 9d9045266..d0ab1e58e 100644
+--- a/src/internet/spotify/spotifyservice.cpp
++++ b/src/internet/spotify/spotifyservice.cpp
+@@ -90,13 +90,8 @@ SpotifyService::SpotifyService(Application* app, InternetModel* parent)
+ // Build the search path for the binary blob.
+ // Look for one distributed alongside clementine first, then check in the
+ // user's home directory for any that have been downloaded.
+-#ifdef Q_OS_MAC
 -  system_blob_path_ = QCoreApplication::applicationDirPath() +
-+  system_blob_path_ = qgetenv("CLEMENTINE_SPOTIFYBLOB") +
-       "/clementine-spotifyblob" CMAKE_EXECUTABLE_SUFFIX;
- #endif
+-                      "/../PlugIns/clementine-spotifyblob";
+-#else
+-  system_blob_path_ = QCoreApplication::applicationDirPath() +
++system_blob_path_ = qgetenv("CLEMENTINE_SPOTIFYBLOB") +
+                       "/clementine-spotifyblob" CMAKE_EXECUTABLE_SUFFIX;
+-#endif
  
--- 
-2.3.6
-
+   local_blob_version_ = QString("version%1-%2bit")
+                             .arg(SPOTIFY_BLOB_VERSION)
diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 78841da46c59..0fbc3c4b00ad 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -1,77 +1,119 @@
-{ stdenv, fetchurl, boost, cmake, gettext, gstreamer, gst-plugins-base
-, liblastfm, qt4, taglib, fftw, glew, qjson, sqlite, libgpod, libplist
-, usbmuxd, libmtp, gvfs, libcdio, libspotify, protobuf, qca2, pkgconfig
-, sparsehash, config, makeWrapper, runCommand, gst_plugins }:
+{ stdenv, fetchFromGitHub, cmake, ecm, gettext, pkgconfig, runCommand
+, liblastfm, taglib, fftw, glew, sqlite, libgpod, libplist
+, usbmuxd, libmtp, gvfs, libcdio, libspotify, protobuf, pcre
+, sparsehash, config, boost, gst_all_1
+, chromaprint, cryptopp, libechonest, libpulseaudio
+, withQt4 ? true, qt4 ? null, qjson ? null, qca2 ? null, makeWrapper
+, withQt5 ? false, qtbase ? null, qttools ? null, qtwebkit ? null, qtx11extras ? null
+}:
 
 let
   withSpotify = config.clementine.spotify or false;
-  withIpod = config.clementine.ipod or false;
-  withMTP = config.clementine.mtp or true;
-  withCD = config.clementine.cd or true;
-  withCloud = config.clementine.cloud or true;
+  withIpod    = config.clementine.ipod    or false;
+  withMTP     = config.clementine.mtp     or true;
+  withCD      = config.clementine.cd      or true;
+  withCloud   = config.clementine.cloud   or true;
 
-  version = "1.2.3";
+  baseVersion = "1.3.1";
+  patchDate   = "20170708";
 
-  exeName = "clementine";
+  rev =     if withQt4 then baseVersion else "fbc2f78f8899ae174b094494ff42fb06d2157b1b";
+  version = if withQt4 then baseVersion else "${baseVersion}-${patchDate}";
+  sha256  = if withQt4 then
+    "0i3jkfs8dbfkh47jq3cnx7pip47naqg7w66vmfszk4d8vj37j62j"
+  else
+    "0hnnvvcd1af1qyhzfph12m7v2ncqsdj3fx1r12d04r3v5fxzihjf";
 
-  src = fetchurl {
-    url = https://github.com/clementine-player/Clementine/archive/1.2.3.tar.gz;
-    sha256 = "1gx1109i4pylz6x7gvp4rdzc6dvh0w6in6hfbygw01d08l26bxbx";
+  src = fetchFromGitHub {
+    owner  = "clementine-player";
+    repo   = "Clementine";
+    inherit rev sha256;
   };
 
   patches = [
-    ./clementine-1.2.1-include-paths.patch
-    ./clementine-dbus-namespace.patch
     ./clementine-spotify-blob.patch
   ];
 
+  prePatch = ''
+    for f in src/main.cpp ext/clementine-spotifyblob/main.cpp ; do
+      substituteInPlace $f \
+        --replace "Clementine-qt5" "Clementine"
+    done
+  '';
+
+  gst_plugins = with gst_all_1; [
+    gst-plugins-base gst-plugins-good gst-libav
+    gst-plugins-ugly
+    # gst-plugins-bad
+  ];
+
   buildInputs = [
     boost
-    cmake
     fftw
     gettext
     glew
-    gst-plugins-base
-    gstreamer
+    gst_all_1.gstreamer
     gvfs
+    libechonest
     liblastfm
-    pkgconfig
+    pcre
     protobuf
-    qca2
-    qjson
-    qt4
     sqlite
     taglib
-  ]
-  ++ stdenv.lib.optionals (withIpod) [libgpod libplist usbmuxd]
-  ++ stdenv.lib.optionals (withMTP) [libmtp]
-  ++ stdenv.lib.optionals (withCD) [libcdio]
-  ++ stdenv.lib.optionals (withCloud) [sparsehash];
+
+    chromaprint
+    cryptopp
+    libpulseaudio
+  ] ++ gst_plugins # gst_plugins is a list
+    ++ stdenv.lib.optionals withQt4 [
+      makeWrapper
+      qt4
+      qca2
+      qjson
+  ] ++ stdenv.lib.optionals withQt5 [
+      qtbase
+      qttools
+      qtwebkit
+      qtx11extras
+  ] ++ stdenv.lib.optionals (withIpod)  [ libgpod libplist usbmuxd ]
+    ++ stdenv.lib.optionals (withMTP)   [ libmtp ]
+    ++ stdenv.lib.optionals (withCD)    [ libcdio ]
+    ++ stdenv.lib.optionals (withCloud) [ sparsehash ];
+
+  nativeBuildInputs = [ cmake ecm pkgconfig ];
+
+  enableParallelBuilding = true;
 
   free = stdenv.mkDerivation {
     name = "clementine-free-${version}";
-    inherit patches src buildInputs;
-    enableParallelBuilding = true;
+    inherit patches src buildInputs nativeBuildInputs enableParallelBuilding;
+    cmakeFlags = [
+      "-DCRYPTOPP_FOUND=1"
+      "-DCRYPTOPP_INCLUDE_DIRS=${cryptopp}/include"
+      "-DCRYPTOPP_LIBRARIES=${cryptopp}/lib/libcryptopp.so"
+      "-Wno-dev"
+    ];
     postPatch = ''
-      sed -i src/CMakeLists.txt \
-        -e 's,-Werror,,g' \
-        -e 's,-Wno-unknown-warning-option,,g' \
-        -e 's,-Wno-unused-private-field,,g'
+      substituteInPlace src/CMakeLists.txt \
+        --replace '-Werror' "" \
+        --replace '-Wno-unknown-warning-option' "" \
+        --replace '-Wno-unused-private-field' ""
+
+      rm -rf 3rdparty/{taglib}
     '';
     meta = with stdenv.lib; {
-      homepage = "http://www.clementine-player.org";
+      homepage = http://www.clementine-player.org;
       description = "A multiplatform music player";
       license = licenses.gpl3Plus;
       platforms = platforms.linux;
-      maintainers = [ maintainers.ttuegel ];
+      maintainers = with maintainers; [ ttuegel ];
     };
   };
 
   # Spotify blob for Clementine
   blob = stdenv.mkDerivation {
     name = "clementine-blob-${version}";
-    # Use the same patches and sources as Clementine
-    inherit patches src;
+    inherit patches src nativeBuildInputs enableParallelBuilding;
     buildInputs = buildInputs ++ [ libspotify ];
     # Only build and install the Spotify blob
     preBuild = ''
@@ -82,14 +124,11 @@ let
       mv $out/bin/clementine-spotifyblob $out/libexec/clementine
       rmdir $out/bin
     '';
-    enableParallelBuilding = true;
     meta = with stdenv.lib; {
-      homepage = "http://www.clementine-player.org";
       description = "Spotify integration for Clementine";
       # The blob itself is Apache-licensed, although libspotify is unfree.
       license = licenses.asl20;
-      platforms = platforms.linux;
-      maintainers = [ maintainers.ttuegel ];
+      inherit (free.meta) homepage platforms maintainers;
     };
   };
 
@@ -97,32 +136,31 @@ in
 
 with stdenv.lib;
 
-runCommand "clementine-${version}"
-{
+runCommand "clementine-${version}" {
   inherit blob free;
-  buildInputs = [ makeWrapper ] ++ gst_plugins; # for the setup-hooks
+  buildInputs = [
+    ecm makeWrapper
+  ] ++ gst_plugins; # for the setup-hooks
   dontPatchELF = true;
   dontStrip = true;
   meta = {
-    homepage = "http://www.clementine-player.org";
     description = "A multiplatform music player"
       + " (" + (optionalString withSpotify "with Spotify, ")
       + "with gstreamer plugins: "
       + concatStrings (intersperse ", " (map (x: x.name) gst_plugins))
       + ")";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.ttuegel ];
+    inherit (free.meta) homepage license platforms maintainers;
   };
 }
 ''
-  mkdir -p $out/bin
-  makeWrapper "$free/bin/${exeName}" "$out/bin/${exeName}" \
-      ${optionalString withSpotify "--set CLEMENTINE_SPOTIFYBLOB \"$blob/libexec/clementine\""} \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
+  mkdir -p $out/{bin,share}
+
+  makeWrapper $free/bin/clementine $out/bin/clementine \
+    ${optionalString withSpotify "--set CLEMENTINE_SPOTIFYBLOB \"$blob/libexec/clementine\""}
 
-  mkdir -p $out/share
-  for dir in applications icons kde4; do
+  for dir in applications icons kde4 kservices5; do
+    if [ -e $free/share/$dir ] ; then
       ln -s "$free/share/$dir" "$out/share/$dir"
+    fi
   done
 ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c26ba7c8263..70818f2dc208 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1321,12 +1321,18 @@ with pkgs;
   cksfv = callPackage ../tools/networking/cksfv { };
 
   clementine = callPackage ../applications/audio/clementine {
-    boost = boost155;
-    gst_plugins = [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-ffmpeg ];
+    # boost = boost155;
+    withQt4 = true;
+    withQt5 = false;
   };
 
   clementineFree = clementine.free;
 
+  clementine-qt5 = libsForQt5.callPackage ../applications/audio/clementine {
+    withQt4 = false;
+    withQt5 = true;
+  };
+
   ciopfs = callPackage ../tools/filesystems/ciopfs { };
 
   citrix_receiver = callPackage ../applications/networking/remote/citrix-receiver { };

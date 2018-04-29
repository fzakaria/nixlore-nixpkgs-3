From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] pulseaudio: remove libOnly
Date: Sun, 29 Apr 2018 20:12:41 +0000
Message-ID: <39683.patch.390a50928bab@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683/commits/390a50928babbabce754fb393d72fe3b0fd7da0d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 39 ++++++++++++-----------------
 pkgs/top-level/aliases.nix          |  1 +
 pkgs/top-level/all-packages.nix     |  5 ----
 3 files changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index ed4a8889c67d..67d7653f7331 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -28,14 +28,11 @@
 
 , zeroconfSupport ? false
 
-, # Whether to build only the library.
-  libOnly ? false
-
 , CoreServices, AudioUnit, Cocoa
 }:
 
 stdenv.mkDerivation rec {
-  name = "${if libOnly then "lib" else ""}pulseaudio-${version}";
+  name = "pulseaudio-${version}";
   version = "11.1";
 
   src = fetchurl {
@@ -62,21 +59,19 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isLinux [ libcap ];
 
   buildInputs =
-    [ libtool libsndfile speexdsp fftwFloat ]
+    [ libtool libsndfile speexdsp fftwFloat libasyncns webrtc-audio-processing ]
     ++ lib.optionals stdenv.isLinux [ glib dbus ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices AudioUnit Cocoa ]
-    ++ lib.optionals (!libOnly) (
-      [ libasyncns webrtc-audio-processing ]
-      ++ lib.optional jackaudioSupport libjack2
-      ++ lib.optionals x11Support [ xorg.xlibsWrapper xorg.libXtst xorg.libXi ]
-      ++ lib.optional useSystemd systemd
-      ++ lib.optionals stdenv.isLinux [ alsaLib udev ]
-      ++ lib.optional airtunesSupport openssl
-      ++ lib.optional gconfSupport gconf
-      ++ lib.optionals bluetoothSupport [ bluez5 sbc ]
-      ++ lib.optional remoteControlSupport lirc
-      ++ lib.optional zeroconfSupport  avahi
-    );
+    ++ lib.optional jackaudioSupport libjack2
+    ++ lib.optionals x11Support [ xorg.xlibsWrapper xorg.libXtst xorg.libXi ]
+    ++ lib.optional useSystemd systemd
+    ++ lib.optionals stdenv.isLinux [ alsaLib udev ]
+    ++ lib.optional airtunesSupport openssl
+    ++ lib.optional gconfSupport gconf
+    ++ lib.optionals bluetoothSupport [ bluez5 sbc ]
+    ++ lib.optional remoteControlSupport lirc
+    ++ lib.optional zeroconfSupport  avahi
+    ;
 
   preConfigure = ''
     # Performs and autoreconf
@@ -104,7 +99,7 @@ stdenv.mkDerivation rec {
       "--with-access-group=audio"
       "--with-bash-completion-dir=\${out}/share/bash-completions/completions"
     ]
-    ++ lib.optional (jackaudioSupport && !libOnly) "--enable-jack"
+    ++ lib.optional jackaudioSupport "--enable-jack"
     ++ lib.optional stdenv.isDarwin "--with-mac-sysroot=/"
     ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${out}/lib/systemd/user";
 
@@ -122,11 +117,9 @@ stdenv.mkDerivation rec {
       "pulseconfdir=$(out)/etc/pulse"
     ];
 
-  postInstall = lib.optionalString libOnly ''
-    rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
-    sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $out/lib/pulseaudio/libpulsecore-${version}.la
-  ''
-    + ''moveToOutput lib/cmake "$dev" '';
+  postInstall = ''
+    moveToOutput lib/cmake "$dev"
+  '';
 
   meta = {
     description = "Sound server for POSIX and Win32 systems";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bac811a42d19..c7edaa5474be 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -122,6 +122,7 @@ mapAliases (rec {
   libjson_rpc_cpp = libjson-rpc-cpp; # added 2017-02-28
   libkrb5 = krb5Full; # added 2018-04-25
   libmysql = mysql.connector-c; # added # 2017-12-28, this was a misnomer refering to libmysqlclient
+  libpulseaudio-vanilla = pulseaudioLight; # added 2018-04-25
   libtidy = html-tidy;  # added 2014-12-21
   links = links2; # added 2016-01-31
   lttngTools = lttng-tools;  # added 2014-07-31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bdce0a7fdc1..b38d1352b7fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12564,11 +12564,6 @@ with pkgs;
 
   # libpulse implementations
 
-  libpulseaudio-vanilla = callPackage ../servers/pulseaudio {
-    libOnly = true;
-    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
-  };
-
   apulse = callPackage ../misc/apulse { };
 
   libpressureaudio = callPackage ../misc/apulse/pressureaudio.nix {

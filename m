From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Fri, 23 Feb 2018 04:04:39 +0000
Message-ID: <35374.patch.fe9eb7217765@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374/commits/fe9eb721776586f91f2e52bd75d96d2f5bc87c38
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This satisfies both people that want to purge every single bit of
PulseAudio from their systems for ethical, religious, and/or security
reasons and those who want to run the daemon for convenience reasons.

This also significantly reduces closure size when not running
PulseAudio daemon since `pressureaudio` (`apulse`) is tiny in
comparison to `pulseaudioLib` and requires only `alsaLib` and `glib`.
---
 nixos/modules/config/pulseaudio.nix           |  3 ++
 pkgs/misc/apulse/pressureaudio.nix            | 20 +++++------
 .../linux/alsa-plugins/default.nix            |  6 ++--
 pkgs/top-level/all-packages.nix               | 35 ++++++++++++++-----
 4 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index a9c5fc75660d..d457ae56cbd7 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -228,6 +228,9 @@ in {
           source = writeText "libao.conf" "default_driver=pulse"; }
       ];
 
+      environment.sessionVariables.LD_LIBRARY_PATH =
+        [ "${getLib overriddenPackage}/lib" ];
+
       # Allow PulseAudio to get realtime priority using rtkit.
       security.rtkit.enable = true;
 
diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
index 255fca842a73..45fe8f2f67a0 100644
--- a/pkgs/misc/apulse/pressureaudio.nix
+++ b/pkgs/misc/apulse/pressureaudio.nix
@@ -1,9 +1,9 @@
-{ stdenv, apulse, libpulseaudio, pkgconfig, intltool, autoreconfHook }:
+{ stdenv, apulse, pulseaudioLib, pkgconfig, intltool, autoreconfHook }:
 
 stdenv.mkDerivation {
   name = "libpressureaudio-${apulse.version}";
 
-  src = libpulseaudio.src;
+  src = pulseaudioLib.src;
 
   nativeBuildInputs = [ pkgconfig intltool autoreconfHook ];
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     cat >> $out/lib/pkgconfig/libpulse.pc << EOF
     Name: libpulse
     Description: PulseAudio Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
+    Version: ${pulseaudioLib.version}-rebootstrapped
     Libs: -L$out/lib -lpulse 
     Cflags: -I$out/include -D_REENTRANT
     EOF
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
     cat >> $out/lib/pkgconfig/libpulse-simple.pc << EOF
     Name: libpulse-simple
     Description: PulseAudio Simplified Synchronous Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
+    Version: ${pulseaudioLib.version}-rebootstrapped
     Libs: -L$out/lib -lpulse-simple 
     Cflags: -I$out/include -D_REENTRANT
     Requires: libpulse
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     cat >> $out/lib/pkgconfig/libpulse-mainloop-glib.pc << EOF
     Name: libpulse-mainloop-glib
     Description: PulseAudio GLib 2.0 Main Loop Wrapper
-    Version: ${libpulseaudio.version}-rebootstrapped
+    Version: ${pulseaudioLib.version}-rebootstrapped
     Libs: -L$out/lib -lpulse-mainloop-glib 
     Cflags: -I$out/include -D_REENTRANT
     Requires: libpulse glib-2.0
@@ -60,22 +60,22 @@ stdenv.mkDerivation {
   '';
 
   meta = apulse.meta // {
-    description = "libpulseaudio without any sound daemons over pure ALSA";
+    description = "libpulse without any sound daemons over pure ALSA";
     longDescription = ''
-      apulse (${apulse.meta.homepage}) implements most of libpulseaudio
+      apulse (${apulse.meta.homepage}) implements most of libpulse
       API over pure ALSA in 5% LOC of the original PulseAudio.
 
       But apulse is made to be used as a wrapper that substitutes its
       replacement libs into LD_LIBRARY_PATH. The problem with that is
-      that you still have to link against the original libpulseaudio.
+      that you still have to link against the original libpulse.
 
       pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
-      with everything you need to replace libpulseaudio completely.
+      with everything you need to replace libpulse completely.
 
       This derivation is a reimplementation of pressureaudio in pure
       nix.
 
-      You can simply override libpulseaudio with this and most
+      You can simply override libpulse with this and most
       packages would just work.
     '';
   };
diff --git a/pkgs/os-specific/linux/alsa-plugins/default.nix b/pkgs/os-specific/linux/alsa-plugins/default.nix
index 949c5e2fadae..18a0d6c214f0 100644
--- a/pkgs/os-specific/linux/alsa-plugins/default.nix
+++ b/pkgs/os-specific/linux/alsa-plugins/default.nix
@@ -1,8 +1,8 @@
 { config, stdenv, fetchurl, lib, pkgconfig, alsaLib, libogg
-, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
+, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux, pulseaudioLib ? null
 , jackSupport ? stdenv.isLinux, libjack2 ? null }:
 
-assert pulseaudioSupport -> libpulseaudio != null;
+assert pulseaudioSupport -> pulseaudioLib != null;
 assert jackSupport -> libjack2 != null;
 
 stdenv.mkDerivation rec {
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   # ToDo: a52, etc.?
   buildInputs =
     [ pkgconfig alsaLib libogg ]
-    ++ lib.optional pulseaudioSupport libpulseaudio
+    ++ lib.optional pulseaudioSupport pulseaudioLib
     ++ lib.optional jackSupport libjack2;
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63b125ff2f82..f27bd84a6932 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -489,10 +489,6 @@ with pkgs;
 
   aptly = callPackage ../tools/misc/aptly { };
 
-  apulse = callPackage ../misc/apulse { };
-
-  libpressureaudio = callPackage ../misc/apulse/pressureaudio.nix { };
-
   archivemount = callPackage ../tools/filesystems/archivemount { };
 
   arandr = callPackage ../tools/X11/arandr { };
@@ -12300,10 +12296,7 @@ with pkgs;
 
   pshs = callPackage ../servers/http/pshs { };
 
-  libpulseaudio = callPackage ../servers/pulseaudio {
-    libOnly = true;
-    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
-  };
+  # PulseAudio daemons
 
   # Name is changed to prevent use in packages;
   # please use libpulseaudio instead.
@@ -12323,6 +12316,32 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
   };
 
+  # libpulse implementations
+
+  apulse = callPackage ../misc/apulse { };
+
+  pressureaudio = callPackage ../misc/apulse/pressureaudio.nix { };
+  libpressureaudio = pressureaudio;
+
+  pulseaudioLib = callPackage ../servers/pulseaudio {
+    libOnly = true;
+    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
+  };
+
+  # We link against pressureaudio by default to provide `libpulse` API
+  # over pure ALSA to apps that refuse to properly work over ALSA
+  # themselves (e.g. Firefox).
+  #
+  # NixOS then overrides this with `pulseaudioLib` via
+  # `LD_LIBRARY_PATH` when user enables the daemon service
+  # (`pressureaudio` and `pulseaudioLib` are link-time-compatible).
+  #
+  # This way users that don't run PulseAudio daemon and don't want to
+  # link against `pulseaudioLib` for ethical, religious, and/or
+  # security reasons don't need to make any overrides, while
+  # PulseAudio daemon users stay happy.
+  libpulseaudio = pressureaudio;
+
   tomcat_connectors = callPackage ../servers/http/apache-modules/tomcat-connectors { };
 
   pies = callPackage ../servers/pies { };

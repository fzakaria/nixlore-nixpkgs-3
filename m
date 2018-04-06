From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pulseaudio: refactor lib-prefixed stuff to multi-output
Date: Fri, 06 Apr 2018 01:31:52 +0000
Message-ID: <38494.patch.910261900e7d@nixpkgs.nixlore.dev>
In-Reply-To: <38494@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494/commits/910261900e7d03942a8aa121e02fadcfef3e4b97
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 13 +++--
 pkgs/servers/pulseaudio/default.nix | 77 ++++++++++++++++-------------
 pkgs/top-level/all-packages.nix     | 11 +----
 3 files changed, 54 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index a9c5fc75660d..4e05c4a6d85a 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -14,7 +14,8 @@ let
 
   overriddenPackage = cfg.package.override
     (optionalAttrs hasZeroconf { zeroconfSupport = true; });
-  binary = "${getBin overriddenPackage}/bin/pulseaudio";
+  getDaemon = getOutput "daemon";  
+  binary = "${getDaemon overriddenPackage}/bin/pulseaudio";
   binaryNoDaemon = "${binary} --daemonize=no";
 
   # Forces 32bit pulseaudio and alsaPlugins to be built/supported for apps
@@ -144,9 +145,9 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = pulseaudioLight;
-        defaultText = "pkgs.pulseaudioLight";
-        example = literalExample "pkgs.pulseaudioFull";
+        default = pulseaudio;
+        defaultText = "pkgs.pulseaudio";
+        example = literalExample "pkgs.pulseaudio.override {};";
         description = ''
           The PulseAudio derivation to use.  This can be used to enable
           features (such as JACK support, Bluetooth) via the
@@ -212,7 +213,9 @@ in {
     }
 
     (mkIf cfg.enable {
-      environment.systemPackages = [ overriddenPackage ];
+      environment.systemPackages = [ overriddenPackage ] 
+        # We won't pollute $PATH with server binaries, as long as we run it as system server
+        ++ optionals nonSystemWide [(getDaemon overridenPackage)];
 
       environment.etc = [
         { target = "asound.conf";
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 6a65e8d03201..b3b99397f2ea 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -2,7 +2,7 @@
 , libsndfile, libtool
 , xorg, libcap, alsaLib, glib
 , avahi, libjack2, libasyncns, lirc, dbus
-, sbc, bluez5, udev, openssl, fftwFloat
+, orc, sbc, bluez5, udev, openssl, fftwFloat
 , speexdsp, systemd, webrtc-audio-processing, gconf ? null
 
 # Database selection
@@ -35,7 +35,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "${if libOnly then "lib" else ""}pulseaudio-${version}";
+  name = "pulseaudio-${version}";
   version = "11.1";
 
   src = fetchurl {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       sha256 = "0gf4w25zi123ghk0njapysvrlljkc3hyanacgiswfnnm1i8sab1q";
     });
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "bin" "daemon" ];
 
   nativeBuildInputs = [ pkgconfig intltool autoreconfHook ];
 
@@ -58,36 +58,37 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isLinux [ libcap ];
 
   buildInputs =
-    [ libtool libsndfile speexdsp fftwFloat ]
+    [ libtool libsndfile speexdsp fftwFloat orc ]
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
+    ++ [ libasyncns webrtc-audio-processing ]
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
-    # Performs and autoreconf
-    export NOCONFIGURE="yes"
-    patchShebangs bootstrap.sh
-    ./bootstrap.sh
-
     # Move the udev rules under $(prefix).
-    sed -i "src/Makefile.in" \
-        -e "s|udevrulesdir[[:blank:]]*=.*$|udevrulesdir = $out/lib/udev/rules.d|g"
 
     # don't install proximity-helper as root and setuid
     sed -i "src/Makefile.in" \
         -e "s|chown root|true |" \
         -e "s|chmod r+s |true |"
+   
+    # cut-off path from default autostartable. In nixos it usually set via
+    # user/system config, and I not sure if autostart still usable if pulseaudio
+    # daemon used from nixpkgs on non-nixos.
+    substituteInPlace src/pulse/client-conf.c --replace "PA_BINARY" "\"pulseaudio\""
+
+    # Fixes: error: po/Makefile.in.in was not created by intltoolize.
+    intltoolize --automake --copy --force
+
   '';
 
   configureFlags =
@@ -97,12 +98,16 @@ stdenv.mkDerivation rec {
     ] ++ lib.optional (!ossWrapper) "--disable-oss-wrapper" ++
     [ "--localstatedir=/var"
       "--sysconfdir=/etc"
+      "--with-module-dir=\${daemon}/lib/pulseaudio"
       "--with-access-group=audio"
-      "--with-bash-completion-dir=\${out}/share/bash-completions/completions"
+      "--with-bash-completion-dir=\${bin}/share/bash-completions/completions"
+      "--with-zsh-completion-dir=\${bin}/share/zsh/site-functions"
+      "--with-udev-rules-dir=\${daemon}/lib/udev/rules.d"
+      "--with-pulsedsp-location=\${bin}/lib/pulseaudio"
     ]
-    ++ lib.optional (jackaudioSupport && !libOnly) "--enable-jack"
+    ++ lib.optional (jackaudioSupport) "--enable-jack"
     ++ lib.optional stdenv.isDarwin "--with-mac-sysroot=/"
-    ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${out}/lib/systemd/user";
+    ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${daemon}/lib/systemd/user";
 
   enableParallelBuilding = true;
 
@@ -114,15 +119,21 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I/usr/include";
 
   installFlags =
-    [ "sysconfdir=$(out)/etc"
-      "pulseconfdir=$(out)/etc/pulse"
+    [ "sysconfdir=$(bin)/etc"
+      "pulseconfdir=$(daemon)/etc/pulse"
     ];
 
-  postInstall = lib.optionalString libOnly ''
-    rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
-    sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $out/lib/pulseaudio/libpulsecore-${version}.la
-  ''
-    + ''moveToOutput lib/cmake "$dev" '';
+  # FIXME: #out/share/pulse/alsa-mixer move to bin, or even to daemon (may require patch)
+  # FIXME: split qpaeq to own derivation, it python script depending qt indirectly 
+  #        (and w/o it fail with a message)
+  postInstall = ''
+    moveToOutput lib/cmake "$dev" 
+    moveToOutput share/vala "$dev"
+    rm $daemon/lib/systemd/user/pulseaudio.service
+    for each in system.pa default.pa client.conf; do
+      substituteInPlace $daemon/etc/pulse/$each --replace $bin $daemon
+    done
+  '';
 
   meta = {
     description = "Sound server for POSIX and Win32 systems";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b88de749aec..deb661f9ce9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12527,11 +12527,7 @@ with pkgs;
 
   # Name is changed to prevent use in packages;
   # please use libpulseaudio instead.
-  pulseaudioLight = callPackage ../servers/pulseaudio {
-    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
-  };
-
-  pulseaudioFull = callPackage ../servers/pulseaudio {
+  pulseaudio = callPackage ../servers/pulseaudio {
     gconf = gnome3.gconf;
     x11Support = true;
     jackaudioSupport = true;
@@ -12545,10 +12541,7 @@ with pkgs;
 
   # libpulse implementations
 
-  libpulseaudio-vanilla = callPackage ../servers/pulseaudio {
-    libOnly = true;
-    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
-  };
+  libpulseaudio-vanilla = pulseaudio;
 
   apulse = callPackage ../misc/apulse { };
 

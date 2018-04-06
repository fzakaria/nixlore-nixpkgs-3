From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pulseaudio: fix broken .pc file, overall improvements
Date: Fri, 06 Apr 2018 01:31:53 +0000
Message-ID: <38494.patch.a605f9ab9045@nixpkgs.nixlore.dev>
In-Reply-To: <38494@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494/commits/a605f9ab90458817d0f5786f8924be2fa609392b
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 49 +++++++++++++++--------------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index b3b99397f2ea..37fd8a947a05 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -28,9 +28,6 @@
 
 , zeroconfSupport ? false
 
-, # Whether to build only the library.
-  libOnly ? false
-
 , CoreServices, AudioUnit, Cocoa
 }:
 
@@ -63,7 +60,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ CoreServices AudioUnit Cocoa ]
     ++ [ libasyncns webrtc-audio-processing ]
     ++ lib.optional jackaudioSupport libjack2
-    ++ lib.optionals x11Support [ xorg.xlibsWrapper xorg.libXtst xorg.libXi ]
+    ++ lib.optionals x11Support [ xorg.libxcb xorg.libX11 xorg.libSM xorg.libICE xorg.libXtst xorg.libXi ]
     ++ lib.optional useSystemd systemd
     ++ lib.optionals stdenv.isLinux [ alsaLib udev ]
     ++ lib.optional airtunesSupport openssl
@@ -73,8 +70,32 @@ stdenv.mkDerivation rec {
     ++ lib.optional zeroconfSupport  avahi
     ;
 
+  configureFlags =
+    [ "--disable-solaris"
+      "--disable-jack"
+      "--disable-oss-output"
+      "--localstatedir=/var"
+      "--sysconfdir=/etc"
+      "--with-access-group=audio"
+    ]
+    ++ lib.optional (!ossWrapper) "--disable-oss-wrapper"
+    ++ lib.optional (jackaudioSupport) "--enable-jack"
+    ++ lib.optional stdenv.isDarwin "--with-mac-sysroot=/"
+    ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${daemon}/lib/systemd/user";
+
+
   preConfigure = ''
-    # Move the udev rules under $(prefix).
+    # We need "expanded" $daemon here, otherwise variable reference falls to .pc files 
+    # FIXME: return all back to configureFlags, when placeholders would be landed.
+    configureFlagsArray+=(
+      "--with-bash-completion-dir=$bin/share/bash-completions/completions"
+      "--with-zsh-completion-dir=$bin/share/zsh/site-functions"
+      "--with-pulsedsp-location=$bin/lib/pulseaudio"
+      "--with-udev-rules-dir=$daemon/lib/udev/rules.d"
+      "--with-module-dir=$daemon/lib/pulseaudio"
+      "--libexecdir=$daemon/libexec"
+      "--datadir=$daemon/share"
+    )
 
     # don't install proximity-helper as root and setuid
     sed -i "src/Makefile.in" \
@@ -91,24 +112,6 @@ stdenv.mkDerivation rec {
 
   '';
 
-  configureFlags =
-    [ "--disable-solaris"
-      "--disable-jack"
-      "--disable-oss-output"
-    ] ++ lib.optional (!ossWrapper) "--disable-oss-wrapper" ++
-    [ "--localstatedir=/var"
-      "--sysconfdir=/etc"
-      "--with-module-dir=\${daemon}/lib/pulseaudio"
-      "--with-access-group=audio"
-      "--with-bash-completion-dir=\${bin}/share/bash-completions/completions"
-      "--with-zsh-completion-dir=\${bin}/share/zsh/site-functions"
-      "--with-udev-rules-dir=\${daemon}/lib/udev/rules.d"
-      "--with-pulsedsp-location=\${bin}/lib/pulseaudio"
-    ]
-    ++ lib.optional (jackaudioSupport) "--enable-jack"
-    ++ lib.optional stdenv.isDarwin "--with-mac-sysroot=/"
-    ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${daemon}/lib/systemd/user";
-
   enableParallelBuilding = true;
 
   # not sure what the best practices are here -- can't seem to find a way

From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leap-motion: init at 2.3.1
Date: Sun, 06 Oct 2019 11:31:27 +0000
Message-ID: <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
In-Reply-To: <70522@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522/commits/cb33096de1d32be3d010e9b85b8ce03fc41c614f
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/leap-motion/default.nix | 90 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/misc/leap-motion/default.nix

diff --git a/pkgs/misc/leap-motion/default.nix b/pkgs/misc/leap-motion/default.nix
new file mode 100644
index 000000000000..05185ae8f19f
--- /dev/null
+++ b/pkgs/misc/leap-motion/default.nix
@@ -0,0 +1,90 @@
+{ stdenv, lib, fetchurl, dpkg, autoPatchelfHook
+, glib, dbus, libX11, libGL, alsaLib, zlib, xorg, libxslt  
+, libxml2, sqlite, libxcb, fontconfig, freetype, libGLU
+, gtk2-x11, atk, gtk2, gdk-pixbuf, pango, cairo }:
+
+stdenv.mkDerivation rec {
+  pname = "leap-motion";
+  version = "2.3.1";
+
+  # non-free binaries
+  src = fetchurl {
+    url = "https://warehouse.leapmotion.com/apps/4186/download";
+    sha256 = "1m3b029734yzhqbi78q36fi59xm9qrf05djshf059hq6ky9qahz0";
+  };
+
+  buildInputs = [
+    glib
+    dbus
+    libGL
+    libGLU
+    alsaLib
+    zlib
+    stdenv.cc.cc.lib
+    xorg.libXrender
+    xorg.libXext
+    xorg.libXi
+    xorg.libSM
+    xorg.libICE
+    libX11
+    libxslt
+    libxml2
+    sqlite
+    libxcb
+    fontconfig
+    gtk2-x11
+    atk
+    gtk2
+    gdk-pixbuf
+    pango
+    cairo
+  ]; 
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  unpackPhase = ''
+    tar xvf $src 
+    dpkg-deb -x Leap_Motion_Installer_Packages_release_public_linux/Leap-*-x64.deb .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share
+    mkdir -p $out/bin/platforms
+    mkdir -p $out/lib
+
+    cp ./usr/lib/Leap/*       $out/lib
+    cp ./usr/bin/*.so         $out/lib
+
+    cp    ./usr/sbin/leapd           $out/bin
+    cp    ./usr/bin/platforms/*      $out/bin/platforms
+    cp    ./usr/bin/LeapControlPanel $out/bin
+    cp    ./usr/bin/Recalibrate      $out/bin
+    cp    ./usr/bin/Visualizer       $out/bin
+
+    cp    ./usr/bin/Playground       $out/
+    cp -r ./usr/bin/Playground_Data  $out/
+    ln -s $out/Playground $out/bin/Playground
+
+    addAutoPatchelfSearchPath $out/lib
+    addAutoPatchelfSearchPath $out/bin
+    autoPatchelf $out/
+
+    cp -r ./usr/share/Leap $out/share/Leap
+    cp -r ./lib/udev $out/lib/udev
+  '';
+
+  dontAutoPatchelf = true;
+  dontStrip = true;
+
+  meta = {
+    homepage = https://www.leapmotion.com/;
+    description = "Core software for the Leap Motion";
+    license = stdenv.lib.licenses.unfree;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.noneucat ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a15a8862563..52c77cbd1dde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24044,6 +24044,8 @@ in
     ;
   kops = kops_1_14;
 
+  leap-motion = callPackage ../misc/leap-motion { };
+
   lguf-brightness = callPackage ../misc/lguf-brightness { };
 
   lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };

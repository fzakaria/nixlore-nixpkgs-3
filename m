From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Postman: init at 5.5.0
Date: Mon, 08 Jan 2018 13:37:45 +0000
Message-ID: <33608.patch.c89c9b3d318a@nixpkgs.nixlore.dev>
In-Reply-To: <33608@nixpkgs.nixlore.dev>
References: <33608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33608/commits/c89c9b3d318a800ddea0812fe7ba62467b315e0d
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/postman/default.nix | 61 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/postman/default.nix

diff --git a/pkgs/development/postman/default.nix b/pkgs/development/postman/default.nix
new file mode 100644
index 000000000000..8c37059f0ada
--- /dev/null
+++ b/pkgs/development/postman/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, alsaLib, atk, buildEnv, bzip2, cairo, cups, curl, dbus_libs
+, expat, fetchurl, flac, fontconfig, freetype, gcc-unwrapped, gconf
+, gdk_pixbuf, glib, gtk2, harfbuzz, icu, libcap, liberation_ttf, libexif
+, libnotify, libopus, libpng, makeWrapper, mesa_noglu, nspr, nss, nssTools
+, pango, pciutils, snappy, speechd, systemd, udev, utillinux, wget
+, xdg_utils, xlibs, xorg, zlib }:
+with stdenv.lib;
+let
+  version = "5.5.0";
+
+  opusWithCustomModes = libopus.override {
+    withCustomModes = true;
+  };
+
+  deps = [
+    glib fontconfig freetype pango cairo xorg.libX11 xorg.libXi atk gconf nss nspr
+    xorg.libXcursor xorg.libXext xorg.libXfixes xorg.libXrender xorg.libXScrnSaver xorg.libXcomposite xorg.libxcb
+    alsaLib xorg.libXdamage xorg.libXtst xorg.libXrandr expat cups
+    dbus_libs gdk_pixbuf gcc-unwrapped.lib
+    systemd
+    libexif
+    liberation_ttf curl utillinux xdg_utils wget
+    flac harfbuzz icu libpng opusWithCustomModes snappy speechd
+    bzip2 libcap
+    gtk2
+  ];
+in
+stdenv.mkDerivation {
+  name = "postman-${version}";
+
+  src = fetchurl {
+    url = "https://dl.pstmn.io/download/version/${version}/linux64";
+    sha256 = "1bz9zaz5wi6qgacppc591p318yz3hm7sm8ks83pngkbq4vjnh3fn";
+  };
+
+  dontPatchELF = true;
+
+  unpackPhase = ''
+    mkdir -p $out
+    cd $out
+    tar xfz $src
+  '';
+
+  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
+  binpath = makeBinPath deps;
+
+  installPhase = ''
+    patchelf --set-rpath $rpath \
+             --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+             $out/Postman/Postman
+
+    mkdir -p $out/bin
+    cat > $out/bin/postman << EOF
+    #!/usr/bin/env sh
+    cd $out/Postman
+    export LD_LIBRARY_PATH=$out/Postman
+    exec ./Postman
+    EOF
+    chmod +x $out/bin/postman
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 547e0704d398..67176f6c2a94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12071,6 +12071,10 @@ with pkgs;
 
   postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
 
+  postman = callPackage ../development/postman/default.nix {
+    gconf = gnome3.gconf;
+  };
+
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus = callPackage ../servers/monitoring/prometheus { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };

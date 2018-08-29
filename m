From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejeans: init at 1.36.9, retire bjnplugin
Date: Wed, 29 Aug 2018 17:38:11 +0000
Message-ID: <45760.patch.a188972c0be4@nixpkgs.nixlore.dev>
In-Reply-To: <45760@nixpkgs.nixlore.dev>
References: <45760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45760/commits/a188972c0be491b81742566fc4535eb1d7cc0a7b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozilla-plugins/bluejeans/default.nix     | 55 --------------
 .../instant-messengers/bluejeans/default.nix  | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 73 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/mozilla-plugins/bluejeans/default.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/bluejeans/default.nix

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/bluejeans/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/bluejeans/default.nix
deleted file mode 100644
index fa98f2a9e785..000000000000
--- a/pkgs/applications/networking/browsers/mozilla-plugins/bluejeans/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ stdenv, fetchurl, xorg, gtk2, glib, gdk_pixbuf, dpkg, libXext, libXfixes
-, libXrender, libuuid, libXrandr, libXcomposite, libpulseaudio
-}:
-
-with stdenv.lib;
-
-let
-
-  rpathInstaller = makeLibraryPath
-    [gtk2 glib stdenv.cc.cc];
-
-  rpathPlugin = makeLibraryPath
-    ([ stdenv.cc.cc gtk2 glib xorg.libX11 gdk_pixbuf libXext libXfixes libXrender libXrandr libXcomposite libpulseaudio ] ++ optional (libuuid != null) libuuid);
-
-in
-
-stdenv.mkDerivation rec {
-  name = "bluejeans-${version}";
-
-  version = "2.180.71.8";
-
-  src = fetchurl {
-    url = "https://swdl.bluejeans.com/skinny/bjnplugin_${version}-1_amd64.deb";
-    sha256 = "1fgjgzss0ghk734xpfidazyknfdn11pmyw77pc3wigl83dvx4nb2";
-  };
-
-  unpackPhase = "${dpkg}/bin/dpkg-deb -x $src .";
-
-  installPhase =
-    ''
-      mkdir -p $out
-      cp -R usr/lib $out/
-
-      plugins=$out/lib/mozilla/plugins
-      patchelf \
-        --set-rpath "${rpathPlugin}" \
-        $plugins/npbjnplugin_${version}.so
-
-      patchelf \
-        --set-rpath "${rpathInstaller}" \
-        $plugins/npbjninstallplugin_${version}.so
-    '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  passthru.mozillaPlugin = "/lib/mozilla/plugins";
-
-  meta = {
-    homepage = http://bluejeans.com;
-    license = stdenv.lib.licenses.unfree;
-    maintainers = with maintainers; [ ocharles kamilchm ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/bluejeans/default.nix b/pkgs/applications/networking/instant-messengers/bluejeans/default.nix
new file mode 100644
index 000000000000..f51d3d9f51f6
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/bluejeans/default.nix
@@ -0,0 +1,72 @@
+{ stdenv, fetchurl, patchelf, rpmextract,
+alsaLib, atk, cairo, dbus, expat, fontconfig, freetype, gdk_pixbuf, glib,
+gnome2, gtk2, libXi, libcap, libnotify, libudev0-shim, nspr, nss, pango, xorg
+}:
+
+let
+
+  rpath = stdenv.lib.makeLibraryPath [
+    stdenv.cc.cc.lib
+    alsaLib
+    atk
+    cairo
+    dbus.lib
+    expat
+    fontconfig.lib
+    freetype
+    gdk_pixbuf
+    glib
+    gnome2.GConf
+    gtk2
+    libcap.lib
+    libnotify
+    libudev0-shim
+    nspr
+    nss
+    pango.out
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+  ];
+
+in
+
+stdenv.mkDerivation rec {
+  name = "bluejeans-${version}";
+  version = "1.36.9";
+
+  src = fetchurl {
+    url = "https://swdl.bluejeans.com/desktop/linux/1.36/${version}/bluejeans-${version}.x86_64.rpm";
+    sha256 = "0sbv742pzqd2cxn3kq10lfi16jah486i9kyrmi8l1rpb9fhyw2m1";
+  };
+
+  unpackCmd = "rpmextract $curSrc";
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ patchelf rpmextract ];
+
+  installPhase = ''
+    mkdir "$out"
+    mv opt "$out"/
+
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${rpath}" \
+      "$out"/opt/bluejeans/bluejeans-bin
+
+    mkdir "$out"/bin
+    ln -s "$out"/opt/bluejeans/bluejeans-bin "$out"/bin/bluejeans
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Bluejeans desktop client";
+    homepage = http://www.bluejeans.com;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da150ae19caf..134b552b2850 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15555,7 +15555,7 @@ with pkgs;
     gtk = gtk3;
   };
 
-  bluejeans = callPackage ../applications/networking/browsers/mozilla-plugins/bluejeans { };
+  bluejeans = callPackage ../applications/networking/instant-messengers/bluejeans { };
 
   bombono = callPackage ../applications/video/bombono {};
 

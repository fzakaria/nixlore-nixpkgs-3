From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: init at 70.0.3538.110-1
Date: Fri, 30 Nov 2018 03:20:00 +0000
Message-ID: <51266.patch.614734b92b3c@nixpkgs.nixlore.dev>
In-Reply-To: <51266@nixpkgs.nixlore.dev>
References: <51266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51266/commits/614734b92b3c00936d0636c37dd8e06e4cd464df
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ungoogled-chromium-bin/default.nix        | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix

diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix b/pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix
new file mode 100644
index 000000000000..ecb3322e9717
--- /dev/null
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix
@@ -0,0 +1,94 @@
+{ stdenv, lib, fetchurl
+
+# default dependencies
+, bzip2, flac, speex, libopus
+, libevent, expat, libjpeg, snappy
+, libpng, libcap
+, xdg_utils, yasm, minizip, libwebp
+, libusb1, pciutils, nss, re2, zlib
+
+, nspr, systemd, kerberos
+, utillinux, alsaLib
+, bison, gperf
+, glib, gtk2, gtk3, dbus-glib
+, libXScrnSaver, libXcursor, libXtst, libGLU_combined
+, protobuf, speechd, libXdamage, cups
+, ffmpeg, libxslt, libxml2, at-spi2-core
+, jdk
+, xorg, gcc-unwrapped
+, libX11, libXcomposite, libXext, libXfixes, libXi, libXrender
+, dbus, pango, cairo, atk, gdk_pixbuf, libXrandr, at-spi2-atk
+}:
+
+let rpath = lib.makeLibraryPath [
+    bzip2 flac speex libopus
+    libevent expat libjpeg snappy
+    libpng libcap
+    xdg_utils yasm minizip libwebp
+    libusb1 pciutils nss re2 zlib
+
+    nspr systemd kerberos
+    utillinux alsaLib
+    bison gperf
+    glib gtk2 gtk3 dbus-glib
+    libXScrnSaver libXcursor libXtst libGLU_combined
+    protobuf speechd libXdamage cups
+    ffmpeg libxslt libxml2 at-spi2-core
+    jdk
+    gcc-unwrapped.lib libX11 xorg.libxcb libXcomposite libXext
+    libXfixes libXi libXrender dbus pango cairo atk gdk_pixbuf
+    libXrandr at-spi2-atk
+];
+
+# Based on https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ungoogled-chromium-bin
+in stdenv.mkDerivation rec {
+    name = "ungoogled-chromium-${version}";
+    version = "70.0.3538.110";
+    _url_id = "6oST9BpB92Lcdtj";
+    pkgrel = "1";
+
+    src = fetchurl {
+        url = "https://cloud.woelkli.com/s/${_url_id}/download";
+        sha256 = "1j2x98s9c4yvs5j1n3gwwjwsa2mmfwn4z52rci8fr4x0a824dafd";
+    };
+
+    dontConfigure = true;
+    dontBuild = true;
+    dontPatchELF = true;
+
+    unpackPhase = "tar xf $src";
+
+    installPhase = ''
+      cp -R ungoogled-chromium_${version}-${pkgrel}_linux $out
+
+      # TODO move *.pak, resources/, *.so, icudtl.dat
+      # to $out/usr/lib/chromium
+
+      patchelf \
+           --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+           --set-rpath "${rpath}" $out/chrome
+
+      mkdir -p $out/bin
+      ln -sf $out/chrome-wrapper $out/bin/chromium-ungoogled
+
+      # TODO the $src does not provide a .desktop file
+      # This needs to be downloaded separately from AUR
+
+      # Icon
+      export icon=48
+      mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
+      ln -s $out/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/chromium.png
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = "https://github.com/Eloston/ungoogled-chromium";
+      description = "Google Chromium, sans integration with Google";
+      longDescription = ''
+        ungoogled-chromium is Google Chromium, sans integration with Google. It also features some tweaks to enhance privacy, control, and transparency (almost all of which require manual activation or enabling).
+        ungoogled-chromium retains the default Chromium experience as closely as possible. Unlike other Chromium forks that have their own visions of a web browser, ungoogled-chromium is essentially a drop-in replacement for Chromium.
+      '';
+      license = licenses.bsd3;
+      maintainers = [ maintainers.rht ];
+      platforms = [ "x86_64-linux" ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d31d2b6125c0..122b02a8219a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16116,6 +16116,8 @@ with pkgs;
 
   chromiumDev = lowPrio (chromium.override { channel = "dev"; });
 
+  chromiumUngoogled = callPackage ../applications/networking/browsers/ungoogled-chromium-bin { };
+
   chuck = callPackage ../applications/audio/chuck {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon CoreAudio CoreMIDI CoreServices Kernel;
   };

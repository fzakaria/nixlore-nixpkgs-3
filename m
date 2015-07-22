From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark-dev: init at 1.99.7
Date: Wed, 22 Jul 2015 21:31:06 +0000
Message-ID: <8956.patch.77c7a7d07240@nixpkgs.nixlore.dev>
In-Reply-To: <8956@nixpkgs.nixlore.dev>
References: <8956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8956/commits/77c7a7d07240cb0fea1f23d89f04dbb09090d4e7
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sniffers/wireshark/dev.nix     | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/networking/sniffers/wireshark/dev.nix

diff --git a/pkgs/applications/networking/sniffers/wireshark/dev.nix b/pkgs/applications/networking/sniffers/wireshark/dev.nix
new file mode 100644
index 000000000000..23a02356e89b
--- /dev/null
+++ b/pkgs/applications/networking/sniffers/wireshark/dev.nix
@@ -0,0 +1,73 @@
+{ stdenv, fetchurl, pkgconfig, perl, flex, bison, libpcap, libnl, c-ares
+, gnutls, libgcrypt, geoip, openssl, lua5, makeDesktopItem, python, libcap, glib
+, withGtk ? false, gtk ? null
+, withQt ? false, qt4 ? null
+}:
+
+assert withGtk -> !withQt && gtk != null;
+assert withQt -> !withGtk && qt4 != null;
+
+with stdenv.lib;
+
+let
+  version = "1.99.7";
+  variant = if withGtk then "gtk" else if withQt then "qt" else "cli";
+in
+
+stdenv.mkDerivation {
+  name = "wireshark-${variant}-${version}";
+
+  src = fetchurl {
+    url = "http://www.wireshark.org/download/src/wireshark-${version}.tar.bz2";
+    sha256 = "12mj2qfga6nw2frzydy8f2l15c1g3x125wil6yqww1xwv8gdad1x";
+  };
+
+  buildInputs = [
+    bison flex perl pkgconfig libpcap lua5 openssl libgcrypt gnutls
+    geoip libnl c-ares python libcap glib
+  ] ++ optional withQt qt4
+    ++ optional withGtk gtk;
+
+  configureFlags = "--disable-usr-local --disable-silent-rules --with-ssl"
+    + (if withGtk then
+         " --with-gtk2 --without-gtk3 --without-qt"
+       else if withQt then
+         " --without-gtk2 --without-gtk3 --with-qt"
+       else " --disable-wireshark");
+
+  desktopItem = makeDesktopItem {
+    name = "Wireshark";
+    exec = "wireshark";
+    icon = "wireshark";
+    comment = "Powerful network protocol analysis suite";
+    desktopName = "Wireshark";
+    genericName = "Network packet analyzer";
+    categories = "Network;System";
+  };
+
+  postInstall = optionalString (withQt || withGtk) ''
+    mkdir -p "$out"/share/applications/
+    mkdir -p "$out"/share/icons/
+    cp "$desktopItem/share/applications/"* "$out/share/applications/"
+    cp image/wsicon.svg "$out"/share/icons/wireshark.svg
+  '' + optionalString withQt ''
+    mv "$out/bin/wireshark-qt" "$out/bin/wireshark"
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://www.wireshark.org/;
+    description = "Powerful network protocol analyzer";
+    license = stdenv.lib.licenses.gpl2;
+
+    longDescription = ''
+      Wireshark (formerly known as "Ethereal") is a powerful network
+      protocol analyzer developed by an international team of networking
+      experts. It runs on UNIX, OS X and Windows.
+    '';
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ simons bjornfor fpletz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e7ca4dcd6e5..682b15570eab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11340,6 +11340,14 @@ let
   wireshark-qt = wireshark-cli.override { withQt = true; };
   wireshark = wireshark-gtk;
 
+  wireshark-dev-cli = callPackage ../applications/networking/sniffers/wireshark/dev.nix {
+    withQt = false;
+    withGtk = false;
+  };
+  wireshark-dev-gtk = wireshark-dev-cli.override { withGtk = true; };
+  wireshark-dev-qt = wireshark-dev-cli.override { withQt = true; };
+  wireshark-dev = wireshark-dev-gtk;
+
   wvdial = callPackage ../os-specific/linux/wvdial { };
 
   fbida = callPackage ../applications/graphics/fbida { };

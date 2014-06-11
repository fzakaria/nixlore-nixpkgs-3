From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] venom: qrcode support
Date: Wed, 11 Jun 2014 16:13:47 +0000
Message-ID: <2903.patch.827f445ded6d@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/827f445ded6d22f56f6bdcffef18027b603f40e2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/venom/default.nix | 13 ++++++++--
 .../libraries/libqrencode/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 37 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/libqrencode/default.nix

diff --git a/pkgs/applications/networking/venom/default.nix b/pkgs/applications/networking/venom/default.nix
index 0be6e133dbf8..76835819de90 100644
--- a/pkgs/applications/networking/venom/default.nix
+++ b/pkgs/applications/networking/venom/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchurl, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, libtoxcore }:
+{ stdenv, fetchurl, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, sodium, libtoxcore, libqrencode
+, qrcodeSupport ? true }:
+
+assert qrcodeSupport -> libqrencode != null;
 
 let
   date = "20140605";
@@ -13,7 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "1fsg6yqjnh199vqwipvcshr8wqw49xpc0l1ramhpf80xaci08v3b";
   };
 
-  buildInputs = [ cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib libtoxcore ];
+  buildInputs = [
+    cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib sodium libtoxcore 
+  ] ++ stdenv.lib.optional qrcodeSupport [ libqrencode ];
+
+  cmakeFlags = ''
+    ${stdenv.lib.optionalString qrcodeSupport "-DENABLE_QR_ENCODE=ON"}
+  '';
 
   meta = {
     description = "Vala/Gtk+ graphical user interface for Tox";
diff --git a/pkgs/development/libraries/libqrencode/default.nix b/pkgs/development/libraries/libqrencode/default.nix
new file mode 100644
index 000000000000..86b6da529821
--- /dev/null
+++ b/pkgs/development/libraries/libqrencode/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, pkgconfig, libpng }:
+
+let
+  version = "3.4.3";
+in
+stdenv.mkDerivation {
+  name = "libqrencode-${version}";
+
+  src = fetchurl {
+    url = "http://fukuchi.org/works/qrencode/qrencode-${version}.tar.bz2";
+    sha256 = "163sb580p570p27imc6jhkfdw15kzp8vy1jq92nip1rwa63i9myz";
+  };
+
+  buildInputs = [ pkgconfig libpng ];
+
+  meta = with stdenv.lib; {
+    description = "C library for encoding data in a QR Code symbol";
+    longDescription = "Libqrencode is a C library for encoding data in a QR Code symbol, a kind of 2D symbology that can be scanned by handy terminals such as a mobile phone with CCD. The capacity of QR Code is up to 7000 digits or 4000 characters, and is highly robust.";
+    homepage = http://fukuchi.org/works/qrencode/index.html;
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.emery ];
+    platforms = platforms.all;
+  };
+} 
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c50c61d19e0..c2ab72ef94c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1396,6 +1396,8 @@ let
 
   libqmi = callPackage ../development/libraries/libqmi { };
 
+  libqrencode = callPackage ../development/libraries/libqrencode { };
+
   libmbim = callPackage ../development/libraries/libmbim { };
 
   libtorrent = callPackage ../tools/networking/p2p/libtorrent { };

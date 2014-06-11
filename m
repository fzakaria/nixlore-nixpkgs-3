From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libtoxcore: libsodium dependency propagates
Date: Wed, 11 Jun 2014 16:13:48 +0000
Message-ID: <2903.patch.1ea8197f4994@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/1ea8197f49949dd305071d5b63955ce79e40a58e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/venom/default.nix |  6 +++---
 .../libraries/libtoxcore/default.nix          | 20 ++++++++++---------
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/venom/default.nix b/pkgs/applications/networking/venom/default.nix
index 76835819de90..f0802ecd4ebd 100644
--- a/pkgs/applications/networking/venom/default.nix
+++ b/pkgs/applications/networking/venom/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, sodium, libtoxcore, libqrencode
-, qrcodeSupport ? true }:
+{ stdenv, fetchurl, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, libtoxcore, libqrencode
+, qrcodeSupport ? false }:
 
 assert qrcodeSupport -> libqrencode != null;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib sodium libtoxcore 
+    cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib libtoxcore 
   ] ++ stdenv.lib.optional qrcodeSupport [ libqrencode ];
 
   cmakeFlags = ''
diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
index 49bb8aa6f547..6eb937cb50ac 100644
--- a/pkgs/development/libraries/libtoxcore/default.nix
+++ b/pkgs/development/libraries/libtoxcore/default.nix
@@ -1,27 +1,29 @@
 { stdenv, fetchurl, autoconf, automake, libtool, libsodium, check
 , pkgconfig, libopus, libvpx
-, avSupport ? true }:
+, avSupport ? false }:
 
 assert avSupport -> pkgconfig != null && libopus != null && libvpx != null;
 
-let
-  version = "63f25f86d";
-  date = "20140611";
-in
 stdenv.mkDerivation rec {
-  name = "tox-core-${date}-${version}";
+  rev = "881b2d900d1998981fb6b9938ec66012d049635f";
+  date = "20140615";
+  name = "tox-core-${date}-${stdenv.lib.strings.substring 0 7 rev}";
 
   src = fetchurl {
-    url = "https://github.com/irungentoo/ProjectTox-Core/tarball/${version}";
+    url = "https://github.com/irungentoo/ProjectTox-Core/tarball/${rev}";
     name = "${name}.tar.gz";
-    sha256 = "194fddqpv40w4yk0sqh5wlpgrm06jmxvgk5530ziahjpf1m5gcw6";
+    sha256 = "186a4dkl3qgxnz51qny87xhyg75741idni3c96h3a44lwps1k913";
   };
 
   buildInputs = [
-    autoconf automake libtool libsodium 
+    autoconf automake libtool
   ] ++ stdenv.lib.optional avSupport [ pkgconfig libopus libvpx ]
     ++ stdenv.lib.optional doCheck [ check ];
 
+  propagatedBuildInputs = [
+    libsodium
+  ];
+
   preConfigure = "./autogen.sh";
 
   # Explicitly link against libgcc_s, to work around the infamous

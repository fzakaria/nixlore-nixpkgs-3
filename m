From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libtoxcore, toxic: update to 20140611
Date: Wed, 11 Jun 2014 16:13:43 +0000
Message-ID: <2903.patch.e1542765d4c4@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/e1542765d4c4b4aa0c8653be46ea41a8cd296c52
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/toxic/default.nix      | 26 +++++------------
 .../libraries/libtoxcore/default.nix          | 29 +++++++------------
 2 files changed, 17 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/toxic/default.nix b/pkgs/applications/networking/instant-messengers/toxic/default.nix
index ded2bbf92500..84d3a6526907 100644
--- a/pkgs/applications/networking/instant-messengers/toxic/default.nix
+++ b/pkgs/applications/networking/instant-messengers/toxic/default.nix
@@ -2,8 +2,8 @@
 , libtoxcore, pkgconfig }:
 
 let
-  version = "b308e19e6b";
-  date = "20140224";
+  version = "328e7f8d57";
+  date = "20140611";
 in
 stdenv.mkDerivation rec {
   name = "toxic-${date}-${version}";
@@ -11,30 +11,18 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://github.com/Tox/toxic/tarball/${version}";
     name = "${name}.tar.gz";
-    sha256 = "0fgkvnpy3dl2h378h796z9md0zg05b3174fgx17b919av6j9x4ma";
+    sha256 = "0kwry6855cwpjb7knfc4a01z1i6q4shmi3zh1aw45vd4ardrc91i";
   };
 
-  preConfigure = ''
-    autoreconf -i
-  '';
-
-  NIX_LDFLAGS = "-lsodium";
-
-  configureFlags = [
-    "--with-libtoxcore-headers=${libtoxcore}/include"
-    "--with-libtoxcore-libs=${libtoxcore}/lib" 
-    "--with-libsodium-headers=${libtoxcore}/include"
-    "--with-libsodium-libs=${libtoxcore}/lib" 
-  ];
+  preConfigure = "autoreconf -i";
 
   buildInputs = [ autoconf libtool automake libtoxcore libsodium ncurses pkgconfig ];
 
-  doCheck = true;
-
   meta = {
     description = "Reference CLI for Tox";
-    license = "GPLv3+";
-    maintainers = with stdenv.lib.maintainers; [ viric ];
+    homepage = https://github.com/Tox/toxic;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = with stdenv.lib.maintainers; [ viric emery ];
     platforms = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
index 81336aed8aad..74597140b8d3 100644
--- a/pkgs/development/libraries/libtoxcore/default.nix
+++ b/pkgs/development/libraries/libtoxcore/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, fetchurl, autoconf, libtool, automake, libsodium, ncurses
-, libconfig, pkgconfig }:
+{ stdenv, fetchurl, autoconf, automake, libtool, libsodium }:
 
 let
-  version = "388b1229b";
-  date = "20140220";
+  version = "63f25f86d";
+  date = "20140611";
 in
 stdenv.mkDerivation rec {
   name = "tox-core-${date}-${version}";
@@ -11,26 +10,18 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://github.com/irungentoo/ProjectTox-Core/tarball/${version}";
     name = "${name}.tar.gz";
-    sha256 = "12vggiv0gyv8a2rd5qrv04b7yhfhxb7r0yh75gg5n4jdpcbhvgsd";
+    sha256 = "194fddqpv40w4yk0sqh5wlpgrm06jmxvgk5530ziahjpf1m5gcw6";
   };
 
-  preConfigure = ''
-    autoreconf -i
-  '';
+  preConfigure = "./autogen.sh";
 
-  configureFlags = [ "--with-libsodium-headers=${libsodium}/include"
-    "--with-libsodium-libs=${libsodium}/lib" 
-    "--enable-ntox" ];
-
-  buildInputs = [ autoconf libtool automake libsodium ncurses libconfig
-    pkgconfig ];
-
-  doCheck = true;
+  buildInputs = [ autoconf automake libtool libsodium ];
 
   meta = {
-    description = "P2P FOSS instant messaging application aimed to replace Skype with crypto";
-    license = "GPLv3+";
-    maintainers = with stdenv.lib.maintainers; [ viric ];
+    description = "P2P FOSS instant messaging library aimed to replace Skype with crypto";
+    homepage = http://tox.im;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ viric emery ];
     platforms = stdenv.lib.platforms.all;
   };
 }

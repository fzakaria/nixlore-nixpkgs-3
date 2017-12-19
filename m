From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brltty: build python bindings
Date: Tue, 19 Dec 2017 21:44:54 +0000
Message-ID: <32866.patch.f8a500f722ba@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866/commits/f8a500f722baf0fe9ef66f0b2f3d796cbbf5d51e
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/brltty/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
index ea1ac6d116b1..8dbcd08fba6e 100644
--- a/pkgs/tools/misc/brltty/default.nix
+++ b/pkgs/tools/misc/brltty/default.nix
@@ -1,35 +1,37 @@
-{ stdenv, fetchurl, pkgconfig, alsaSupport, alsaLib ? null, bluez, systemdSupport, systemd ? null }:
+{ stdenv, fetchurl, pkgconfig, python3, alsaSupport, alsaLib ? null, bluez, systemdSupport, systemd ? null }:
 
 assert alsaSupport -> alsaLib != null;
 assert systemdSupport -> systemd != null;
 
 stdenv.mkDerivation rec {
   name = "brltty-5.5";
-  
+
   src = fetchurl {
     url = "http://brltty.com/archive/${name}.tar.gz";
     sha256 = "0slrqanwj9cm7ql0rpb296xq676zrc1sjyr13lh5lygp4b8qfpci";
   };
-  
-  nativeBuildInputs = [ pkgconfig ];
+
+  nativeBuildInputs = [ pkgconfig python3.pkgs.cython ];
   buildInputs = [ bluez ]
     ++ stdenv.lib.optional alsaSupport alsaLib
     ++ stdenv.lib.optional systemdSupport systemd;
-  
+
   meta = {
     description = "Access software for a blind person using a braille display";
     longDescription = ''
       BRLTTY is a background process (daemon) which provides access to the Linux/Unix
       console (when in text mode) for a blind person using a refreshable braille display.
       It drives the braille display, and provides complete screen review functionality.
-      Some speech capability has also been incorporated. 
+      Some speech capability has also been incorporated.
     '';
     homepage = http://www.brltty.com/;
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.bramd ];
     platforms = stdenv.lib.platforms.all;
   };
-  
+
+  makeFlags = [ "PYTHON_PREFIX=$(out)" ];
+
   preConfigurePhases = [ "preConfigure" ];
 
   preConfigure = ''

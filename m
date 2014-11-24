From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove unused stuff leave only faust itself, it's libraries, and cpp architecture files that can be used as examples.
Date: Mon, 24 Nov 2014 05:04:41 +0000
Message-ID: <5104.patch.3e714701e5f5@nixpkgs.nixlore.dev>
In-Reply-To: <5104@nixpkgs.nixlore.dev>
References: <5104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5104/commits/3e714701e5f59a86bcb42b1beca298366f2005ca
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 1 +
 pkgs/applications/audio/faust/default.nix | 8 ++++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 8631c4ba83c5..d02e2cec53d5 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -98,6 +98,7 @@
   lovek323 = "Jason O'Conal <jason@oconal.id.au>";
   ludo = "Ludovic Courtès <ludo@gnu.org>";
   madjar = "Georges Dubus <georges.dubus@compiletoi.net>";
+  magnetophon = "Bart Brouns <bart@magnetophon.nl>";
   manveru = "Michael Fellinger <m.fellinger@gmail.com>";
   marcweber = "Marc Weber <marco-oweber@gmx.de>";
   matejc = "Matej Cotman <cotman.matej@gmail.com>";
diff --git a/pkgs/applications/audio/faust/default.nix b/pkgs/applications/audio/faust/default.nix
index e9f47088f527..bcfd6020a4fc 100644
--- a/pkgs/applications/audio/faust/default.nix
+++ b/pkgs/applications/audio/faust/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, unzip, pkgconfig,  gcc }:
+{ fetchurl, stdenv, unzip }:
 
 stdenv.mkDerivation rec {
 
@@ -9,13 +9,17 @@ stdenv.mkDerivation rec {
     sha256 = "068vl9536zn0j4pknwfcchzi90rx5pk64wbcbd67z32w0csx8xm1";
   };
 
-  buildInputs = [ unzip pkgconfig gcc ];
+  buildInputs = [ unzip ];
 
   patchPhase=''
+    sed -i '77,101d' Makefile
     sed -i 's#?= $(shell uname -s)#:= Linux#g'  architecture/osclib/oscpack/Makefile
     sed -e "s@\$FAUST_INSTALL /usr/local /usr /opt /opt/local@$out@g" -i tools/faust2appls/faustpath
     '';
 
+  postInstallPhase=''
+    rm -rf $out/include/
+    '';
   
   makeFlags="PREFIX=$(out)";
 

From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmpk: 0.5.1 -> 0.6.2
Date: Fri, 05 Jan 2018 22:40:47 +0000
Message-ID: <33491.patch.7a33860b1244@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491/commits/7a33860b12449b8d814dad3d4bf8cb37f97d7b52
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vmpk/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/vmpk/default.nix b/pkgs/applications/audio/vmpk/default.nix
index dde96764fe6c..25bfd04c75d4 100644
--- a/pkgs/applications/audio/vmpk/default.nix
+++ b/pkgs/applications/audio/vmpk/default.nix
@@ -1,9 +1,9 @@
 { stdenv, fetchurl, cmake, pkgconfig
-, qt4, libjack2
+, qt5, libpthreadstubs, libXdmcp, drumstick, docbook_xsl, libjack2
 }:
 
 let
-  version = "0.5.1";
+  version = "0.6.2";
 in stdenv.mkDerivation rec {
   name = "vmpk-${version}";
 
@@ -15,11 +15,11 @@ in stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url = "mirror://sourceforge/vmpk/${version}/${name}.tar.bz2";
-    sha256 = "11fqnxgs9hr9255d93n7lazxzjwn8jpmn23nywdksh0pb1ffvfrc";
+    url = "mirror://sourceforge/vmpk/${version}/${name}a.tar.bz2";
+    sha256 = "0259iikvxnfdiifrh02g8xgcxikrkca4nhd3an8xzx0bd6bk8ifi";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  buildInputs = [ qt4 libjack2 ];
+  buildInputs = [ qt5.qtbase qt5.qtsvg qt5.qttools qt5.qtx11extras libpthreadstubs libXdmcp drumstick docbook_xsl libjack2 ];
 }

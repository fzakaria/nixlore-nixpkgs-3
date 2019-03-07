From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix Datovka build
Date: Thu, 07 Mar 2019 17:05:36 +0000
Message-ID: <57031.patch.c4f703a75d77@nixpkgs.nixlore.dev>
In-Reply-To: <57031@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031/commits/c4f703a75d77cc649d36cda2d73e66df28d43c1f
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/datovka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
index 6e7924210095..1f9e4b34d48a 100644
--- a/pkgs/applications/networking/datovka/default.nix
+++ b/pkgs/applications/networking/datovka/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libxml2, libisds, qmake, qtbase, qtsvg}:
+{ stdenv, fetchurl, libxml2, libisds, qmake, qtbase, qtsvg }:
 
 stdenv.mkDerivation rec {
   name = "datovka-${version}";
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ libxml2 ];
-  buildInputs = [ libisds qmake qtbase qtsvg ];
+  buildInputs = [ libisds qmake qtbase qtsvg libxml2 ];
+  NIX_CFLAGS_COMPILE = [ "-I${libxml2.dev}/include/libxml2/" ];
 
   meta = with stdenv.lib; {
     description = "Client application for operating Czech government-provided Databox infomation system";

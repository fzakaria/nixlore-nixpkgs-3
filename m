From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stellarium: wrap binary using `wrapQtProgram`
Date: Fri, 22 Jul 2016 20:46:11 +0000
Message-ID: <17186.patch.1bedecb4f917@nixpkgs.nixlore.dev>
In-Reply-To: <17186@nixpkgs.nixlore.dev>
References: <17186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17186/commits/1bedecb4f9178da2e50a9b14873e8186bc619e8a
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #13582 where Stellarium segfaults when starting.
---
 .../applications/science/astronomy/stellarium/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
index 618a594c8cc5..6959a6d73dca 100644
--- a/pkgs/applications/science/astronomy/stellarium/default.nix
+++ b/pkgs/applications/science/astronomy/stellarium/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, cmake, freetype, libpng, mesa, gettext, openssl, perl, libiconv
-, qtscript, qtserialport, qttools
+, qtscript, qtserialport, qttools, makeQtWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "1xxil0rv61zc08znfv83cpsc47y1gjl2f3njhz0pn5zd8jpaa15a";
   };
 
+  nativeBuildInputs = [ makeQtWrapper ];
+
   buildInputs = [
     cmake freetype libpng mesa gettext openssl perl libiconv qtscript
     qtserialport qttools
@@ -17,6 +19,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    wrapQtProgram "$out/bin/stellarium"
+  '';
+
   meta = {
     description = "Free open-source planetarium";
     homepage = "http://stellarium.org/";

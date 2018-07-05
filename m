From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] emv: use wrapCommand
Date: Thu, 05 Jul 2018 15:56:34 +0000
Message-ID: <43074.patch.18989b108519@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/18989b108519c4bbc2ac62aab0589a9765d11fd7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/emv/default.nix | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/emv/default.nix b/pkgs/tools/misc/emv/default.nix
index 6f491ac93496..34c79c1fc13f 100644
--- a/pkgs/tools/misc/emv/default.nix
+++ b/pkgs/tools/misc/emv/default.nix
@@ -1,26 +1,18 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "emv-${version}";
-  version = "1.95";
+{ wrapCommand, lib, bash, fetchurl }:
 
+let
   src = fetchurl {
     url = "http://www.i0i0.de/toolchest/emv";
     sha256 = "7e0e12afa45ef5ed8025e5f2c6deea0ff5f512644a721f7b1b95b63406a8f7ce";
   };
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -pv $out/bin
-    cp $src $out/bin/emv
-    chmod +x $out/bin/emv
-  '';
-
-  meta = {
+in wrapCommand "emv" {
+  version = "1.95";
+  executable = "${bash}/bin/bash";
+  makeWrapperArgs = [ "--add-flags ${src}" ];
+  meta = with lib; {
     homepage = http://www.i0i0.de/toolchest/emv;
     description = "Editor Move: Rename files with your favourite text editor";
-    license = stdenv.lib.licenses.publicDomain;
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.publicDomain;
+    platforms = platforms.unix;
   };
 }

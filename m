From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] zbar: drop pygtk support
Date: Mon, 09 Sep 2019 23:20:16 +0000
Message-ID: <68389.patch.da135c2704e4@nixpkgs.nixlore.dev>
In-Reply-To: <68389@nixpkgs.nixlore.dev>
References: <68389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68389/commits/da135c2704e405e7e576a4e394027043d9781529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is deprecated and we do not actually use it anywhere
---
 pkgs/tools/graphics/zbar/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 116f32a701b3..74503862785f 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , imagemagickBig
 , pkgconfig
-, python2Packages
 , perl
 , libX11
 , libv4l
@@ -17,14 +16,11 @@
 , enableDbus ? stdenv.isLinux
 }:
 
-let
-  inherit (python2Packages) pygtk python;
-in
 stdenv.mkDerivation rec {
   pname = "zbar";
   version = "0.23";
 
-  outputs = [ "out" "py" "lib" "dev" "doc" "man" ];
+  outputs = [ "out" "lib" "dev" "doc" "man" ];
 
   src = fetchFromGitHub {
     owner = "mchehab";
@@ -42,8 +38,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     imagemagickBig
-    python
-    pygtk
     perl
     libX11
   ] ++ lib.optionals enableDbus [
@@ -55,7 +49,9 @@ stdenv.mkDerivation rec {
     qt5.qtx11extras
   ];
 
-  configureFlags = (if enableDbus then [
+  configureFlags = [
+    "--without-python"
+  ] ++ (if enableDbus then [
     "--with-dbusconfdir=${placeholder "out"}/etc"
   ] else [
     "--without-dbus"
@@ -65,11 +61,6 @@ stdenv.mkDerivation rec {
     "--without-qt"
   ];
 
-  makeFlags = [
-    "pyexecdir=${placeholder "py"}/${python.sitePackages}"
-    "pythondir=${placeholder "py"}/${python.sitePackages}"
-  ];
-
   meta = with lib; {
     description = "Bar code reader";
     longDescription = ''

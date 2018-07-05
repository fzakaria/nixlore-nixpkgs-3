From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] apktool: use wrapCommand
Date: Thu, 05 Jul 2018 15:56:32 +0000
Message-ID: <43074.patch.cb6f5bdd4ee5@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/cb6f5bdd4ee56a3b3176fe4968ce8b851a40fd05
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/apktool/default.nix | 32 +++++++---------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/apktool/default.nix b/pkgs/development/tools/apktool/default.nix
index 91caf0348a4e..437959be1698 100644
--- a/pkgs/development/tools/apktool/default.nix
+++ b/pkgs/development/tools/apktool/default.nix
@@ -1,32 +1,20 @@
-{ stdenv, fetchurl, makeWrapper, jre, buildTools }:
+{ wrapCommand, fetchurl, jre, buildTools, lib }:
 
-stdenv.mkDerivation rec {
-  name = "apktool-${version}";
-  version = "2.3.3";
-
-  src = fetchurl {
+let
+  jar = fetchurl {
     urls = [
       "https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_${version}.jar"
       "https://github.com/iBotPeaches/Apktool/releases/download/v${version}/apktool_${version}.jar"
     ];
     sha256 = "1wjpn1wxg8fid2mch5ili35xqvasa3pk8h1xaiygw5idpxh3cm0f";
   };
-
-  phases = [ "installPhase" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    install -D ${src} "$out/libexec/apktool/apktool.jar"
-    mkdir -p "$out/bin"
-    makeWrapper "${jre}/bin/java" "$out/bin/apktool" \
-        --add-flags "-jar $out/libexec/apktool/apktool.jar" \
-        --prefix PATH : "${buildTools}/build-tools/25.0.1/"
-  '';
-
-  meta = with stdenv.lib; {
+  version = "2.3.3";
+in wrapCommand "apktool" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = ["--add-flags -jar" "--add-flags ${jar}"
+                     "--prefix PATH : ${buildTools}/build-tools/25.0.1"];
+  meta = with lib; {
     description = "A tool for reverse engineering Android apk files";
     homepage    = https://ibotpeaches.github.io/Apktool/;
     license     = licenses.asl20;

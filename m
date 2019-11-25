From: "Kyle Sferrazza" <kyle.sferrazza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ipscan: build from deb, and add desktop file
Date: Mon, 25 Nov 2019 22:21:15 +0000
Message-ID: <74209.patch.f23600317a2c@nixpkgs.nixlore.dev>
In-Reply-To: <74209@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209/commits/f23600317a2cada93e8943d8b12fa14ea4db5f38
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ipscan/default.nix | 32 ++++++++++++++------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
index 2af8d5024487..0b640551b647 100644
--- a/pkgs/tools/security/ipscan/default.nix
+++ b/pkgs/tools/security/ipscan/default.nix
@@ -1,32 +1,34 @@
-{ stdenv, fetchurl, jdk, jre, swt, makeWrapper, xorg }:
+{ stdenv, fetchurl, jdk, jre, swt, makeWrapper, xorg, dpkg }:
 
-let
+stdenv.mkDerivation rec {
   pname = "ipscan";
   version = "3.6.2";
 
-  jar = fetchurl {
-    url = "https://github.com/angryip/ipscan/releases/download/${version}/ipscan-linux64-${version}.jar";
-    sha256 = "0fmrrxanw46g53jvlb50516jqwqjzky564bf3df9i3ymjffrfnw4";
+  src = fetchurl {
+    url = "https://github.com/angryip/ipscan/releases/download/${version}/ipscan_${version}_amd64.deb";
+    sha256 = "0wnnnabpj0dsxdijvss5sl9kd4i6rmcq55zbas33xs3c5g305ssk";
   };
 
-  jarName = "${pname}-${version}.jar";
-  jarPath = "$out/share/java/${jarName}";
-in stdenv.mkDerivation rec {
-  inherit pname version;
-
-  dontUnpack = true;
+  sourceRoot = ".";
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $src .";
 
   buildInputs = [ makeWrapper jdk ];
 
   installPhase = ''
     mkdir -p $out/share/java
-    ln -s ${jar} ${jarPath}
+    cp usr/lib/ipscan/ipscan-linux64-${version}.jar $out/share/java/${pname}-${version}.jar
+
     makeWrapper ${jre}/bin/java $out/bin/ipscan \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${stdenv.lib.makeLibraryPath [ swt xorg.libXtst ]}" \
-      --add-flags "-Xmx256m -Djava.library.path=${swt}/lib -cp ${jar}:${swt}/jars/swt.jar net.azib.ipscan.Main"
-  '';
+      --add-flags "-Xmx256m -Djava.library.path=${swt}/lib -cp $out/share/java/${pname}-${version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
 
-  passthru.jar = jar;
+    mkdir -p $out/share/applications
+    cp usr/share/applications/ipscan.desktop $out/share/applications/ipscan.desktop
+    substituteInPlace $out/share/applications/ipscan.desktop --replace "/usr/bin" "$out/bin"
+
+    mkdir -p $out/share/pixmaps
+    cp usr/share/pixmaps/ipscan.png $out/share/pixmaps/ipscan.png
+  '';
 
   meta = with stdenv.lib; {
     description = "Fast and friendly network scanner";

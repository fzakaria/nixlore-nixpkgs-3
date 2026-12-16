From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] raw2ometiff: add bftools dependency
Date: Wed, 16 Dec 2026 16:29:15 +0000
Message-ID: <603259.patch.97ac0d3077fc@nixpkgs.nixlore.dev>
In-Reply-To: <603259@nixpkgs.nixlore.dev>
References: <603259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603259/commits/97ac0d3077fc3e61c2fad564ddfdc79d368ce745
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raw2ometiff/package.nix | 31 ++++++++++++++-----------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
index 9d6d27b0cdd6..aad745302de5 100644
--- a/pkgs/by-name/ra/raw2ometiff/package.nix
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -4,6 +4,7 @@
   makeWrapper,
   fetchzip,
   jdk11,
+  bftools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,26 +13,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/glencoesoftware/raw2ometiff/releases/download/v${finalAttrs.version}/raw2ometiff-${finalAttrs.version}.zip";
-    sha256 = "sha256-1f6rajdhvcsgclm9csj8k79mwz7njywn1z7cmdib8kp41vk252p7";
+    sha256 = "sha256-ZmWXEI3qjBJ9u2+5IDKrx4DmTAkqSao/bORa75li/ko=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk11 ];
+  buildInputs = [
+    jdk11
+    bftools
+  ];
 
   installPhase = ''
-        mkdir -p $out/bin $out/lib
-        
-        if [ -d "raw2ometiff-${finalAttrs.version}" ]; then
-          cp -r raw2ometiff-${finalAttrs.version}/* $out/lib/
-        else
-          cp -r . $out/lib/
-        fi
-        
-        cat <<EOF > $out/bin/raw2ometiff
-    #!/bin/sh
-    exec ${jdk11}/bin/java -jar $out/lib/raw2ometiff-${finalAttrs.version}.jar "\$@"
+    mkdir -p $out/bin $out/lib
+    find . -name "*.jar" -exec cp {} $out/lib/ \;
+
+    mkdir -p $out/lib/config
+    find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
+
+    cat <<EOF > $out/bin/raw2ometiff
+      #!/bin/sh
+      exec ${jdk11}/bin/java -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.pyramid.PyramidFromDirectoryWriter "\$@"
     EOF
-        chmod +x $out/bin/raw2ometiff
+
+    chmod +x $out/bin/raw2ometiff
   '';
 
   meta = with lib; {

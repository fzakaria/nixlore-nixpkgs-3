From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fix: use explicit main class to enable custom classpath
Date: Wed, 16 Dec 2026 16:29:42 +0000
Message-ID: <603260.patch.4f4d77af12ef@nixpkgs.nixlore.dev>
In-Reply-To: <603260@nixpkgs.nixlore.dev>
References: <603260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603260/commits/4f4d77af12efe63f96a4a03a48316fc1076f4f11
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 11 ++++++-----
 pkgs/by-name/ra/raw2ometiff/package.nix    |  9 ++++++---
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
index 891a17dfe6e7..26237bf754ea 100644
--- a/pkgs/by-name/bi/bioformats2raw/package.nix
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -4,6 +4,7 @@
   makeWrapper,
   fetchzip,
   jdk11,
+  bftools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,23 +17,23 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk11 ];
+  buildInputs = [
+    jdk11
+    bftools
+  ];
 
   installPhase = ''
         mkdir -p $out/bin $out/lib
         
-        # Copy all JARs from anywhere in the unpack tree to $out/lib
         find . -name "*.jar" -exec cp {} $out/lib/ \;
         
-        # Specifically preserve the logback config in the standard location
-        # search for logback.xml and place it in $out/lib/config/logback.xml
         mkdir -p $out/lib/config
         find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
         
         cat <<EOF > $out/bin/bioformats2raw
     #!/bin/sh
     export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
-    exec ${jdk11}/bin/java \$JAVA_OPTS -cp "$out/lib/*" -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
+    exec ${jdk11}/bin/java \$JAVA_OPTS -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.bioformats2raw.Converter "\$@"
     EOF
         chmod +x $out/bin/bioformats2raw
   '';
diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
index 17cd628b92da..20df69b3c8ba 100644
--- a/pkgs/by-name/ra/raw2ometiff/package.nix
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -4,6 +4,7 @@
   makeWrapper,
   fetchzip,
   jdk11,
+  bftools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,20 +17,22 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk11 ];
+  buildInputs = [
+    jdk11
+    bftools
+  ];
 
   installPhase = ''
         mkdir -p $out/bin $out/lib
         
         find . -name "*.jar" -exec cp {} $out/lib/ \;
         
-        # Try to preserve config if it exists
         mkdir -p $out/lib/config
         find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
         
         cat <<EOF > $out/bin/raw2ometiff
     #!/bin/sh
-    exec ${jdk11}/bin/java -cp "$out/lib/*" -jar $out/lib/raw2ometiff-${finalAttrs.version}.jar "\$@"
+    exec ${jdk11}/bin/java -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.pyramid.PyramidFromDirectoryWriter "\$@"
     EOF
         chmod +x $out/bin/raw2ometiff
   '';

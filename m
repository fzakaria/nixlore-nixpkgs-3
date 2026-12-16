From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix: flatten lib directory and fix jar path
Date: Wed, 16 Dec 2026 16:29:41 +0000
Message-ID: <603260.patch.c6f875f4e5a6@nixpkgs.nixlore.dev>
In-Reply-To: <603260@nixpkgs.nixlore.dev>
References: <603260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603260/commits/c6f875f4e5a67e179c49abff17da087178f894fc
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 24 ++++++------
 pkgs/by-name/ra/raw2ometiff/package.nix    | 45 ++++++++++++++++++++++
 2 files changed, 58 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ra/raw2ometiff/package.nix

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
index 5f0b1292556f..891a17dfe6e7 100644
--- a/pkgs/by-name/bi/bioformats2raw/package.nix
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -19,20 +19,22 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ jdk11 ];
 
   installPhase = ''
-            mkdir -p $out/bin $out/lib
-            
-            if [ -d "bioformats2raw-${finalAttrs.version}" ]; then
-              cp -r bioformats2raw-${finalAttrs.version}/* $out/lib/
-            else
-              cp -r . $out/lib/
-            fi
-            
-            cat <<EOF > $out/bin/bioformats2raw
+        mkdir -p $out/bin $out/lib
+        
+        # Copy all JARs from anywhere in the unpack tree to $out/lib
+        find . -name "*.jar" -exec cp {} $out/lib/ \;
+        
+        # Specifically preserve the logback config in the standard location
+        # search for logback.xml and place it in $out/lib/config/logback.xml
+        mkdir -p $out/lib/config
+        find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
+        
+        cat <<EOF > $out/bin/bioformats2raw
     #!/bin/sh
     export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
-    exec ${jdk11}/bin/java \$JAVA_OPTS -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
+    exec ${jdk11}/bin/java \$JAVA_OPTS -cp "$out/lib/*" -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
     EOF
-            chmod +x $out/bin/bioformats2raw
+        chmod +x $out/bin/bioformats2raw
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
new file mode 100644
index 000000000000..17cd628b92da
--- /dev/null
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  fetchzip,
+  jdk11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raw2ometiff";
+  version = "0.10.1";
+
+  src = fetchzip {
+    url = "https://github.com/glencoesoftware/raw2ometiff/releases/download/v${finalAttrs.version}/raw2ometiff-${finalAttrs.version}.zip";
+    sha256 = "sha256-1f6rajdhvcsgclm9csj8k79mwz7njywn1z7cmdib8kp41vk252p7";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jdk11 ];
+
+  installPhase = ''
+        mkdir -p $out/bin $out/lib
+        
+        find . -name "*.jar" -exec cp {} $out/lib/ \;
+        
+        # Try to preserve config if it exists
+        mkdir -p $out/lib/config
+        find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
+        
+        cat <<EOF > $out/bin/raw2ometiff
+    #!/bin/sh
+    exec ${jdk11}/bin/java -cp "$out/lib/*" -jar $out/lib/raw2ometiff-${finalAttrs.version}.jar "\$@"
+    EOF
+        chmod +x $out/bin/raw2ometiff
+  '';
+
+  meta = with lib; {
+    description = "Java application to convert a directory of tiles to an OME-TIFF pyramid";
+    homepage = "https://github.com/glencoesoftware/raw2ometiff";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = [ ];
+  };
+})

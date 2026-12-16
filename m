From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix: use /bin/sh for shebangs to avoid interpreter errors
Date: Wed, 16 Dec 2026 16:29:14 +0000
Message-ID: <603259.patch.754fb18a9a81@nixpkgs.nixlore.dev>
In-Reply-To: <603259@nixpkgs.nixlore.dev>
References: <603259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603259/commits/754fb18a9a815d274154a4a80e1bde6903f5b1cb
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 46 ++++++++++++++++++++++
 pkgs/by-name/ra/raw2ometiff/package.nix    |  2 +-
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bi/bioformats2raw/package.nix

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
new file mode 100644
index 000000000000..0ac3c5926ac3
--- /dev/null
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  fetchzip,
+  jdk11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bioformats2raw";
+  version = "0.14.0";
+
+  src = fetchzip {
+    url = "https://github.com/glencoesoftware/bioformats2raw/releases/download/v${finalAttrs.version}/bioformats2raw-${finalAttrs.version}.zip";
+    sha256 = "sha256-c8m7VtoO+GFUnrAP4a+i1zXccw9XfKILBhsA9i02KbE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jdk11 ];
+
+  installPhase = ''
+        mkdir -p $out/bin $out/lib
+        
+        if [ -d "bioformats2raw-${finalAttrs.version}" ]; then
+          cp -r bioformats2raw-${finalAttrs.version}/* $out/lib/
+        else
+          cp -r . $out/lib/
+        fi
+        
+        cat <<EOF > $out/bin/bioformats2raw
+    #!/bin/sh
+    export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
+    exec ${jdk11}/bin/java \$JAVA_OPTS -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
+    EOF
+        chmod +x $out/bin/bioformats2raw
+  '';
+
+  meta = with lib; {
+    description = "Java application to convert image file formats to OME-NGFF Zarr";
+    homepage = "https://github.com/glencoesoftware/bioformats2raw";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
index 9998b0f31dfa..9d6d27b0cdd6 100644
--- a/pkgs/by-name/ra/raw2ometiff/package.nix
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
         fi
         
         cat <<EOF > $out/bin/raw2ometiff
-    #!${stdenv.cc}/bin/sh
+    #!/bin/sh
     exec ${jdk11}/bin/java -jar $out/lib/raw2ometiff-${finalAttrs.version}.jar "\$@"
     EOF
         chmod +x $out/bin/raw2ometiff

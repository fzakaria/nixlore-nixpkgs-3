From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fix: use /bin/sh for bioformats2raw shebang
Date: Wed, 16 Dec 2026 16:29:40 +0000
Message-ID: <603260.patch.2bbfcf6cff3e@nixpkgs.nixlore.dev>
In-Reply-To: <603260@nixpkgs.nixlore.dev>
References: <603260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603260/commits/2bbfcf6cff3e320b210aaf955b53600d90004fe5
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
index 5352a2b48358..5f0b1292556f 100644
--- a/pkgs/by-name/bi/bioformats2raw/package.nix
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -19,20 +19,20 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ jdk11 ];
 
   installPhase = ''
-        mkdir -p $out/bin $out/lib
-        
-        if [ -d "bioformats2raw-${finalAttrs.version}" ]; then
-          cp -r bioformats2raw-${finalAttrs.version}/* $out/lib/
-        else
-          cp -r . $out/lib/
-        fi
-        
-        cat <<EOF > $out/bin/bioformats2raw
-    #!${stdenv.cc}/bin/sh
+            mkdir -p $out/bin $out/lib
+            
+            if [ -d "bioformats2raw-${finalAttrs.version}" ]; then
+              cp -r bioformats2raw-${finalAttrs.version}/* $out/lib/
+            else
+              cp -r . $out/lib/
+            fi
+            
+            cat <<EOF > $out/bin/bioformats2raw
+    #!/bin/sh
     export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
     exec ${jdk11}/bin/java \$JAVA_OPTS -jar $out/lib/bioformats2raw-${finalAttrs.version}.jar "\$@"
     EOF
-        chmod +x $out/bin/bioformats2raw
+            chmod +x $out/bin/bioformats2raw
   '';
 
   meta = with lib; {

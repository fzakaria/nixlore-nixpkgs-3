From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] improve: formatting
Date: Wed, 16 Dec 2026 16:29:43 +0000
Message-ID: <603260.patch.211be8d4ac29@nixpkgs.nixlore.dev>
In-Reply-To: <603260@nixpkgs.nixlore.dev>
References: <603260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603260/commits/211be8d4ac29aae92e8aaabde1e3ad3ee20e349f
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioformats2raw/package.nix | 24 +++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bi/bioformats2raw/package.nix b/pkgs/by-name/bi/bioformats2raw/package.nix
index 26237bf754ea..c24df4dfd858 100644
--- a/pkgs/by-name/bi/bioformats2raw/package.nix
+++ b/pkgs/by-name/bi/bioformats2raw/package.nix
@@ -23,19 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-        mkdir -p $out/bin $out/lib
-        
-        find . -name "*.jar" -exec cp {} $out/lib/ \;
-        
-        mkdir -p $out/lib/config
-        find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
-        
-        cat <<EOF > $out/bin/bioformats2raw
-    #!/bin/sh
-    export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
-    exec ${jdk11}/bin/java \$JAVA_OPTS -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.bioformats2raw.Converter "\$@"
+    mkdir -p $out/bin $out/lib
+    find . -name "*.jar" -exec cp {} $out/lib/ \;
+
+    mkdir -p $out/lib/config
+    find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
+
+    cat <<EOF > $out/bin/bioformats2raw
+      #!/bin/sh
+      export JAVA_OPTS="--add-opens java.base/java.lang=ALL-UNNAMED"
+      exec ${jdk11}/bin/java \$JAVA_OPTS -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.bioformats2raw.Converter "\$@"
     EOF
-        chmod +x $out/bin/bioformats2raw
+
+    chmod +x $out/bin/bioformats2raw
   '';
 
   meta = with lib; {

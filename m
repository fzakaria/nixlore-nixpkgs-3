From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] raw2ometiff: follow modern guildelines
Date: Thu, 17 Dec 2026 08:16:48 +0000
Message-ID: <603569.patch.e9cd3cc18754@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/e9cd3cc18754da878d98425c37b868c2a2cc8666
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raw2ometiff/package.nix | 32 +++++++++++--------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
index 5b02fe094502..0928593ec7b7 100644
--- a/pkgs/by-name/ra/raw2ometiff/package.nix
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -1,7 +1,6 @@
 {
-  stdenv,
   lib,
-  makeWrapper,
+  stdenv,
   fetchzip,
   jdk11,
   bftools,
@@ -13,39 +12,36 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/glencoesoftware/raw2ometiff/releases/download/v${finalAttrs.version}/raw2ometiff-${finalAttrs.version}.zip";
-    sha256 = "sha256-ZmWXEI3qjBJ9u2+5IDKrx4DmTAkqSao/bORa75li/ko=";
+    hash = "sha256-ZmWXEI3qjBJ9u2+5IDKrx4DmTAkqSao/bORa75li/ko=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
     jdk11
     bftools
   ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/lib
-    find . -name "*.jar" -exec cp {} $out/lib/ \;
+    mkdir -p "$out/bin" "$out/lib/config"
+    find . -name "*.jar" -exec install -Dm644 {} "$out/lib/" \;
+    find . -name "logback.xml" -exec install -Dm644 {} "$out/lib/config/" \;
 
-    mkdir -p $out/lib/config
-    find . -name "logback.xml" -exec cp {} $out/lib/config/logback.xml \;
-
-    cat <<EOF > $out/bin/raw2ometiff
-      #!/bin/sh
-      exec ${jdk11}/bin/java -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.pyramid.PyramidFromDirectoryWriter "\$@"
+    cat > "$out/bin/raw2ometiff" <<EOF
+    #!/bin/sh
+    exec ${jdk11}/bin/java -cp "$out/lib/*:${bftools}/share/java/bioformats_package.jar" com.glencoesoftware.pyramid.PyramidFromDirectoryWriter "\$@"
     EOF
-
-    chmod +x $out/bin/raw2ometiff
+    chmod +x "$out/bin/raw2ometiff"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Java application to convert a directory of tiles to an OME-TIFF pyramid";
     homepage = "https://github.com/glencoesoftware/raw2ometiff";
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl2;
+    mainProgram = "raw2ometiff";
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [ technics3 ];
   };
 })

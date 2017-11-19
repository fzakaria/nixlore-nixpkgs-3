From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] schemaspy: nitpicks
Date: Sun, 19 Nov 2017 04:15:12 +0000
Message-ID: <31815.patch.cca9bb1cc5e4@nixpkgs.nixlore.dev>
In-Reply-To: <31815@nixpkgs.nixlore.dev>
References: <31815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31815/commits/cca9bb1cc5e4593eaff0476a642b4e8a39c25260
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/schemaspy/default.nix      | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
index a1d355259865..ab62fdf3d523 100644
--- a/pkgs/development/tools/database/schemaspy/default.nix
+++ b/pkgs/development/tools/database/schemaspy/default.nix
@@ -13,25 +13,23 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     jre
-    makeWrapper
   ];
 
-  buildPhase = "true";
+  nativeBuildInputs = [
+    makeWrapper
+  ];
 
   wrappedPath = lib.makeBinPath [
     graphviz
   ];
 
-  installPhase =
-    ''
-      mkdir -p "$out/share/java"
-      cp ${src} "$out/share/java/${name}.jar"
+  installPhase = ''
+    install -D ${src} "$out/share/java/${name}.jar"
 
-      mkdir -p $out/bin
-      makeWrapper ${jre}/bin/java $out/bin/schemaspy \
-        --add-flags "-jar $out/share/java/${name}.jar" \
-        --prefix PATH : "$wrappedPath"
-    '';
+    makeWrapper ${jre}/bin/java $out/bin/schemaspy \
+      --add-flags "-jar $out/share/java/${name}.jar" \
+      --prefix PATH : "$wrappedPath"
+  '';
 
   meta = with lib; {
     homepage = "http://schemaspy.org";

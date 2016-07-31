From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] geogebra: Use makeWrapper to create bin/geogebra
Date: Sun, 31 Jul 2016 12:40:50 +0000
Message-ID: <17400.patch.040a66f4ad83@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/040a66f4ad8350136063eada1095b0e796ec9065
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/default.nix         | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 6f87fa0e8a2f..cc87b12da478 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, jre, makeDesktopItem}:
+{stdenv, fetchurl, jre, makeDesktopItem, makeWrapper}:
 
 stdenv.mkDerivation rec {
   name = "geogebra-${version}";
@@ -29,24 +29,20 @@ stdenv.mkDerivation rec {
     mimeType = "application/vnd.geogebra.file;application/vnd.geogebra.tool;";
   };
 
-  installPhase = ''
-    install -dm755 "$out/share/geogebra"
-    install "geogebra/"* -t "$out/share/geogebra/"
-    mkdir "$out/bin"
+  buildInputs = [makeWrapper];
 
-    cat <<EOF >"$out/bin/geogebra"
-    #! $SHELL
-    export GG_PATH="$out/share/geogebra"
-    export JAVACMD="${jre}/bin/java"
-    exec "\$GG_PATH/geogebra" "\$@"
-    EOF
+  installPhase = ''
+    install -D geogebra/* -t "$out/share/geogebra/"
 
-    chmod +x "$out/bin/geogebra"
+    makeWrapper "$out/share/geogebra/geogebra" "$out/bin/geogebra" \
+      --set JAVACMD "${jre}/bin/java" \
+      --set GG_PATH "$out/share/geogebra"
 
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications/
+    install -Dm644 "${desktopItem}/share/applications/"* \
+      -t $out/share/applications/
 
-    install -Dm644 "../geogebra-logo.svg" "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+    install -Dm644 "../geogebra-logo.svg" \
+      "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
   '';
 
   meta = {

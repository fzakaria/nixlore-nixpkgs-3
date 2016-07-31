From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] geogebra: Fix indentation and replace builder.sh
Date: Sun, 31 Jul 2016 12:40:46 +0000
Message-ID: <17400.patch.274d7ae81145@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/274d7ae811453367484afcda22e060850adfb63c
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/builder.sh          | 22 -------------------
 .../science/math/geogebra/default.nix         | 21 +++++++++++++-----
 2 files changed, 16 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/science/math/geogebra/builder.sh

diff --git a/pkgs/applications/science/math/geogebra/builder.sh b/pkgs/applications/science/math/geogebra/builder.sh
deleted file mode 100644
index 14591a6e892e..000000000000
--- a/pkgs/applications/science/math/geogebra/builder.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-source $stdenv/setup
-
-installPhase() {
-
-	install -dm755 "${out}/share/geogebra"
-	install "geogebra/"* -t "${out}/share/geogebra/"
-
-#	install -Dm644 "${srcdir}/geogebra.desktop" "${pkgdir}/usr/share/applications/geogebra.desktop"
-#	install -Dm644 "${srcdir}/geogebra-logo.svg" "${pkgdir}/usr/share/icons/hicolor/scalable/apps/geogebra.svg"
-	mkdir "$out/bin"
-
-	cat <<EOF > $out/bin/geogebra
-#! $SHELL
-export GG_PATH="$out/share/geogebra"
-export JAVACMD="$jre/bin/java"
-
-exec "\$GG_PATH/geogebra" "\$@"
-EOF
-
-	chmod +x "$out/bin/geogebra"
-}
-genericBuild
diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 2640fd457cc5..c375af75b5cf 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -7,14 +7,25 @@ in
     name = "geogebra-${version}";
     inherit version;
 
-    builder = ./builder.sh;
-
-        src = fetchurl {
-          url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
+    src = fetchurl {
+      url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
       sha256 = "da96e1c9a10fd066a1814937993809a8c964f6f2ca1660246f823eb0afe5ee52";
     };
 
-    inherit jre;
+    installPhase = ''
+      install -dm755 "$out/share/geogebra"
+      install "geogebra/"* -t "$out/share/geogebra/"
+      mkdir "$out/bin"
+
+      cat <<EOF >"$out/bin/geogebra"
+      #! $SHELL
+      export GG_PATH="$out/share/geogebra"
+      export JAVACMD="${jre}/bin/java"
+      exec "\$GG_PATH/geogebra" "\$@"
+      EOF
+
+      chmod +x "$out/bin/geogebra"
+      '';
 
     meta = {
       description = "Dynamic mathematics software with graphics, algebra and spreadsheets";

From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] geogebra: Add .desktop file
Date: Sun, 31 Jul 2016 12:40:49 +0000
Message-ID: <17400.patch.614f6d25d7d3@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/614f6d25d7d300894ebeee84cf53cda09ac06ef0
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/default.nix         | 86 ++++++++++++-------
 1 file changed, 54 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 799e87d7a33c..6f87fa0e8a2f 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -1,41 +1,63 @@
-{stdenv, fetchurl, jre}:
+{stdenv, fetchurl, jre, makeDesktopItem}:
 
-let
+stdenv.mkDerivation rec {
+  name = "geogebra-${version}";
   version = "5.0.265.0";
-in
-  stdenv.mkDerivation {
-    name = "geogebra-${version}";
-    inherit version;
 
-    src = fetchurl {
+  srcs = [
+    (fetchurl {
       url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
       sha256 = "74e5abfa098ee0fc464cd391cd3ef6db474ff25e8ea4fbcd82c4b4b5d3d5c459";
-    };
+    })
+    (fetchurl {
+      url = "http://static.geogebra.org/images/geogebra-logo.svg";
+      sha256 = "55ded6b5ec9ad382494f858d8ab5def0ed6c7d529481cd212863b2edde3b5e07";
+    })
+  ];
 
-    installPhase = ''
-      install -dm755 "$out/share/geogebra"
-      install "geogebra/"* -t "$out/share/geogebra/"
-      mkdir "$out/bin"
+  # We need to unpack the tarball or copy the svg file
+  unpackCmd = "tar -xjf $curSrc || (stripHash $curSrc; cp $curSrc ./$strippedName)";
 
-      cat <<EOF >"$out/bin/geogebra"
-      #! $SHELL
-      export GG_PATH="$out/share/geogebra"
-      export JAVACMD="${jre}/bin/java"
-      exec "\$GG_PATH/geogebra" "\$@"
-      EOF
+  desktopItem = makeDesktopItem {
+    name = "geogebra";
+    exec = "geogebra";
+    icon = "geogebra";
+    desktopName = "Geogebra";
+    genericName = "Geogebra";
+    comment = meta.description;
+    categories = "Education;Science;Math;";
+    mimeType = "application/vnd.geogebra.file;application/vnd.geogebra.tool;";
+  };
 
-      chmod +x "$out/bin/geogebra"
-    '';
+  installPhase = ''
+    install -dm755 "$out/share/geogebra"
+    install "geogebra/"* -t "$out/share/geogebra/"
+    mkdir "$out/bin"
+
+    cat <<EOF >"$out/bin/geogebra"
+    #! $SHELL
+    export GG_PATH="$out/share/geogebra"
+    export JAVACMD="${jre}/bin/java"
+    exec "\$GG_PATH/geogebra" "\$@"
+    EOF
+
+    chmod +x "$out/bin/geogebra"
 
-    meta = {
-      description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
-      longDescription = ''
-        Dynamic mathematics software for all levels of education that brings
-        together geometry, algebra, spreadsheets, graphing, statistics and
-        calculus in one easy-to-use package.
-      '';
-      homepage = https://www.geogebra.org/;
-      license = with stdenv.lib.licenses; [gpl3  cc-by-nc-sa-30 geogebra];
-      platforms = stdenv.lib.platforms.all;
-    };
-  }
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+
+    install -Dm644 "../geogebra-logo.svg" "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+  '';
+
+  meta = {
+    description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
+    longDescription = ''
+      Dynamic mathematics software for all levels of education that brings
+      together geometry, algebra, spreadsheets, graphing, statistics and
+      calculus in one easy-to-use package.
+    '';
+    homepage = https://www.geogebra.org/;
+    license = with stdenv.lib.licenses; [gpl3  cc-by-nc-sa-30 geogebra];
+    platforms = stdenv.lib.platforms.all;
+  };
+}

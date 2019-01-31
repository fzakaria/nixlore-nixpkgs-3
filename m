From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oldschool-runescape: init package
Date: Thu, 31 Jan 2019 10:13:19 +0000
Message-ID: <54985.patch.2a2de75434a1@nixpkgs.nixlore.dev>
In-Reply-To: <54985@nixpkgs.nixlore.dev>
References: <54985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54985/commits/2a2de75434a1e9f96bc413a8a891558d6841da5b
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/oldschool-runescape/default.nix | 70 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/games/oldschool-runescape/default.nix

diff --git a/pkgs/games/oldschool-runescape/default.nix b/pkgs/games/oldschool-runescape/default.nix
new file mode 100644
index 000000000000..7983223b98e6
--- /dev/null
+++ b/pkgs/games/oldschool-runescape/default.nix
@@ -0,0 +1,70 @@
+{ stdenv, fetchurl, makeDesktopItem, p7zip, cabextract, jre }:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "OSRuneScape";
+    exec = "oldschool-runescape";
+    icon = "jagexappletviewer";
+    terminal = "false";
+    comment = "An MMO based off of the 2007 version of RuneScape";
+    type = "Application";
+    categories = "Game;RolePlaying;";
+    desktopName = "Old School RuneScape";
+    genericName = "Old School RuneScape";
+    startupNotify = "false";
+  };
+in stdenv.mkDerivation rec {
+  name = "oldschool-runescape";
+
+  src = fetchurl {
+    name = "oldschool.msi";
+    url = http://www.runescape.com/downloads/oldschool.msi?1548915139541;
+    sha256 = "1h0h7wakr20k2kq01yap45wfz9y47flqd0sr2grg7fya8hsbmgqb";
+  };
+
+  phases = [ "buildPhase" "installPhase" ];
+
+  nativeBuildInputs = [ p7zip cabextract ];
+
+  buildInputs = [ jre ];
+
+  buildPhase = ''
+    ${p7zip}/bin/7z x ${src}
+    ${cabextract}/bin/cabextract rslauncher.cab
+
+    mv JagexAppletViewerJarFile.F77C1A97_9A40_44D4_983D_751571B24CE4 jagexappletviewer.jar
+    mv JagexAppletViewerPngFile jagexappletviewer.png
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share $out/bin
+
+    cp -r ${desktopItem}/share/applications $out/share
+    install -Dm644 jagexappletviewer.png $out/share/icons/hicolor/64x64/jagexappletviewer.png
+    install -Dm644 jagexappletviewer.jar $out/share/java/jagexappletviewer.jar
+
+    cat > $out/bin/oldschool-runescape <<EOF
+    #! $shell
+    if [ ! -d "\$USER/.jagexclient" ]
+    then
+      mkdir -p \$USER/.jagexclient/images
+      cp $out/share/icons/hicolor/64x64/jagexappletviewer.png \$USER/.jagexclient/images
+    fi
+
+    exec ${jre}/bin/java -Dsun.java2d.uiScale=2.5 -Djava.class.path=$out/share/java/jagexappletviewer.jar \
+                         -Dcom.jagex.config=http://oldschool.runescape.com/jav\_config.ws \
+                         -Dhttps.protocols=TLSv1,TLSv1.1,TLSv1.2 \
+                         jagexappletviewer \$USER/.jagexclient/images
+    EOF
+
+    chmod a+x $out/bin/oldschool-runescape
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://oldschool.runescape.com;
+    description = "Old School Runescape is an MMO based off of the 2007 version of RuneScape";
+    maintainers = [ maintainers.MP2E ];
+    platforms = platforms.unix;
+    license = licenses.unfreeRedistributable;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8822197c049..54dde79e975d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8898,6 +8898,8 @@ in
 
   omniorb = callPackage ../development/tools/omniorb { };
 
+  oldschool-runescape = callPackage ../games/oldschool-runescape { jre = jdk11; };
+
   opengrok = callPackage ../development/tools/misc/opengrok { };
 
   openocd = callPackage ../development/tools/misc/openocd { };

From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry-bin: init at 5.0 v99
Date: Mon, 28 Oct 2019 21:44:08 +0000
Message-ID: <72198.patch.b6392881a106@nixpkgs.nixlore.dev>
In-Reply-To: <72198@nixpkgs.nixlore.dev>
References: <72198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72198/commits/b6392881a10648bdf0bce38b6d5c67a50513f11f
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry-bin/default.nix | 46 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  3 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/games/mindustry-bin/default.nix

diff --git a/pkgs/games/mindustry-bin/default.nix b/pkgs/games/mindustry-bin/default.nix
new file mode 100644
index 000000000000..962cd61d9b01
--- /dev/null
+++ b/pkgs/games/mindustry-bin/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, makeWrapper, makeDesktopItem, jdk, jre, openal, libpulseaudio }:
+
+stdenv.mkDerivation rec {
+  version = "99";
+  pname = "mindustry-bin";
+
+  src = fetchurl {
+    url = "https://github.com/Anuken/Mindustry/releases/download/v${version}/Mindustry.jar";
+    sha256 = "07fhcfhw6fvxdx191rzapkpy1nhgim6k9ps6zq6iwa30gpz5685l";
+  };
+
+  desktopItem = makeDesktopItem {
+    comment =  meta.description;
+    name = "mindustry";
+    desktopName = "Mindustry";
+    genericName = "Tower Defense Game";
+    categories = "Application;Games";
+    icon = "mindustry";
+    exec = "mindustry";
+  };
+
+  buildInputs = [ makeWrapper jdk ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/java $out/share/icons
+
+    cp -r ${desktopItem}/share/applications $out/share/
+
+    jar xf $src icons/icon_64.png
+    cp icons/icon_64.png $out/share/icons/mindustry.png
+
+    ln -s $src $out/share/java/mindustry.jar
+    makeWrapper ${jre}/bin/java $out/bin/mindustry \
+      --add-flags "-jar $out/share/java/mindustry.jar"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "a sandbox tower defense game written in Java";
+    homepage = https://mindustrygame.github.io/;
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66a70dbb2e4..9b1b7893ec96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22492,6 +22492,9 @@ in
 
   minetest = minetestclient_5;
 
+  mindustry = mindustry-bin;
+  mindustry-bin = callPackage ../games/mindustry-bin { };
+
   mnemosyne = callPackage ../games/mnemosyne {
     python = python3;
   };

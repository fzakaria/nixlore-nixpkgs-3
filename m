From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] astah-community: nitpicks
Date: Sun, 22 Oct 2017 15:38:43 +0000
Message-ID: <30691.patch.ea636179f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <30691@nixpkgs.nixlore.dev>
References: <30691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30691/commits/ea636179f5b04f0cfdc20988a2d9e4095bf9990b
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/astah-community/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/astah-community/default.nix b/pkgs/applications/graphics/astah-community/default.nix
index bd55cb9468d4..72d367d8fea2 100644
--- a/pkgs/applications/graphics/astah-community/default.nix
+++ b/pkgs/applications/graphics/astah-community/default.nix
@@ -37,20 +37,22 @@ stdenv.mkDerivation {
     sha256 = "1lkl30jdjiarvh2ap9rjabvrq9qhrlmfrasv3vvkag22y9w4l499";
   };
 
-  buildInputs = [ unzip makeWrapper ];
+  nativeBuildInputs = [ unzip makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/share
-    mkdir -p $out/share/pixmaps
-    mkdir -p $out/share/mime/packages
-    mkdir -p $out/bin
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
     cp -r . $out/share/astah
     cp -r ${desktopItem}/share/applications $out/share/applications
-    cp ${desktopIcon} $out/share/pixmaps/${name}.png
-    cp ${mimeXml} $out/share/mime/packages/${name}.xml
+
+    install -D ${desktopIcon} $out/share/pixmaps/${name}.png
+    install -D ${mimeXml} $out/share/mime/packages/${name}.xml
 
     makeWrapper ${jre}/bin/java $out/bin/astah \
       --add-flags "-jar $out/share/astah/astah-community.jar"
+
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {

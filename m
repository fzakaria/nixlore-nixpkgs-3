From: "Amin Bandali" <amin@aminb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alloy: improvements based on @Mic92's suggestions
Date: Mon, 24 Sep 2018 05:20:38 +0000
Message-ID: <47262.patch.460c015dee84@nixpkgs.nixlore.dev>
In-Reply-To: <47262@nixpkgs.nixlore.dev>
References: <47262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47262/commits/460c015dee84ce45ef4a67d1ffc04b98def58329
X-GitHub-Login: bandali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index f09494a04254..7ff5633072e1 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, jre, makeDesktopItem }:
+{ stdenv, fetchurl, jre, makeWrapper, makeDesktopItem }:
 
 let generic = { major, version, src }:
 
@@ -16,21 +16,15 @@ let generic = { major, version, src }:
       categories = "Development;IDE;Education;";
     };
 
-    buildInputs = [ jre ];
+    nativeBuildInputs = [ makeWrapper ];
 
-    phases = [ "installPhase" ];
-
-    installPhase = ''
+    buildCommand = ''
       jar=$out/share/alloy/${nameMajor}.jar
-
       install -Dm644 ${src} $jar
 
-      cat << EOF > ${nameMajor}
-      #!${stdenv.shell}
-      exec ${jre}/bin/java -jar $jar "\''${@}"
-      EOF
-
-      install -Dm755 ${nameMajor} $out/bin/${nameMajor}
+      mkdir -p $out/bin
+      makeWrapper ${jre}/bin/java $out/bin/${nameMajor} --add-flags \
+       "-jar $jar"
 
       install -Dm644 ${./icon.png} $out/share/pixmaps/${nameMajor}.png
       cp -r ${desktopItem}/share/applications $out/share

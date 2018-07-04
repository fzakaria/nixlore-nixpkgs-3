From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: Run legends-browser with a suitable working directory
Date: Wed, 04 Jul 2018 23:18:37 +0000
Message-ID: <43057.patch.472d8dcb9159@nixpkgs.nixlore.dev>
In-Reply-To: <43057@nixpkgs.nixlore.dev>
References: <43057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43057/commits/472d8dcb9159110a61a7ebd0cace826900ca6b3c
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../legends-browser/default.nix               | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/legends-browser/default.nix b/pkgs/games/dwarf-fortress/legends-browser/default.nix
index 06a40bb85c9e..3bc4fa9c4bb5 100644
--- a/pkgs/games/dwarf-fortress/legends-browser/default.nix
+++ b/pkgs/games/dwarf-fortress/legends-browser/default.nix
@@ -1,24 +1,32 @@
-{ stdenv, fetchurl, jre }:
+{ stdenvNoCC, buildEnv, writeShellScriptBin, fetchurl, jre }:
 
-stdenv.mkDerivation rec {
+let
   name = "legends-browser-${version}";
   version = "1.17.1";
 
-  src = fetchurl {
+  jar = fetchurl {
     url = "https://github.com/robertjanetzko/LegendsBrowser/releases/download/${version}/legendsbrowser-${version}.jar";
     sha256 = "05b4ksbl4481rh3ykfirbp6wvxhppcd5mvclhn9995gsrcaj8gx9";
   };
-
-  unpackPhase = "true";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    ln -s $src $out/legends-browser.jar
-    echo "${jre}/bin/java -jar $out/legends-browser.jar" > $out/bin/legends-browser
-    chmod a+x $out/bin/legends-browser
+  
+  script = writeShellScriptBin "legends-browser" ''
+    set -eu
+    BASE="$HOME/.local/share/df_linux/legends-browser/"
+    mkdir -p "$BASE"
+    cd "$BASE"
+    if [[ ! -e legendsbrowser.properties ]]; then
+      echo 'Creating initial configuration for legends-browser'
+      echo "last=$(cd ..; pwd)" > legendsbrowser.properties
+    fi
+    ${jre}/bin/java -jar ${jar}
   '';
+in
+
+buildEnv {
+  inherit name;
+  paths = [ script ];
 
-  meta = with stdenv.lib; {
+  meta = with stdenvNoCC.lib; {
     description = "A multi-platform, open source, java-based legends viewer for dwarf fortress";
     maintainers = with maintainers; [ Baughn ];
     license = licenses.mit;

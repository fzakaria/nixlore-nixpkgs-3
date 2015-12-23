From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: init at 9060
Date: Wed, 23 Dec 2015 23:41:18 +0000
Message-ID: <11919.patch.1cc78783bc2a@nixpkgs.nixlore.dev>
In-Reply-To: <11919@nixpkgs.nixlore.dev>
References: <11919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11919/commits/1cc78783bc2a416e342f29b36194d08ed9eec559
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/josm/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/misc/josm/default.nix

diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
new file mode 100644
index 000000000000..275cc8ff2adb
--- /dev/null
+++ b/pkgs/applications/misc/josm/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, stdenv, bash, jre8 }:
+
+stdenv.mkDerivation rec {
+  name = "josm-${version}";
+  version = "9060";
+
+  src = fetchurl {
+    url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
+    sha256 = "0c1q0bs3x1j9wzmb52xnppdyvni4li5khbfja7axn2ml09hqa0j2";
+  };
+
+  phases = [ "installPhase" ];
+
+  buildInputs = [ jre8 ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/java
+    cp -v $src $out/share/java/josm.jar
+    cat > $out/bin/josm <<EOF
+    #!${bash}/bin/bash
+    exec ${jre8}/bin/java -jar $out/share/java/josm.jar "\$@"
+    EOF
+    chmod 755 $out/bin/josm
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An extensible editor for ​OpenStreetMap";
+    homepage = https://josm.openstreetmap.de/;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2163fd81f78c..6a4ae56ab66c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12204,6 +12204,8 @@ let
 
   joe = callPackage ../applications/editors/joe { };
 
+  josm = callPackage ../applications/misc/josm { };
+
   jbrout = callPackage ../applications/graphics/jbrout { };
 
   jumanji = callPackage ../applications/networking/browsers/jumanji {

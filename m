From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] eclipse-anyedittools: init at 2.4.15.201504172030
Date: Mon, 27 Jul 2015 21:05:38 +0000
Message-ID: <9020.patch.7866456443e7@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020/commits/7866456443e7c295dceb75cfb927fcf3797cfcf8
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also introduces some infrastructure surrounding Eclipse
plugins.
---
 pkgs/applications/editors/eclipse/default.nix |  3 ++
 pkgs/applications/editors/eclipse/plugins.nix | 54 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/editors/eclipse/plugins.nix

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 32039acca005..97227e617aca 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -3,6 +3,7 @@
 , glib, gtk, libXtst, jre
 , webkitgtk2 ? null  # for internal web browser
 , buildEnv, writeText, runCommand
+, recurseIntoAttrs, callPackage
 }:
 
 assert stdenv ? glibc;
@@ -353,4 +354,6 @@ in {
         ln -s ${eclipse}/share $out/
       '';
 
+  plugins = recurseIntoAttrs (callPackage ./plugins.nix { });
+
 }
diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
new file mode 100644
index 000000000000..a280df08f150
--- /dev/null
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchurl, unzip }:
+
+let
+
+  # Helper for the common case where we have separate feature and
+  # plugin JARs.
+  buildEclipsePlugin = { name, version, javaName, srcFeature, srcPlugin, meta }:
+    stdenv.mkDerivation {
+      name = "eclipse-" + name;
+      inherit meta;
+
+      srcs = [ srcFeature srcPlugin ];
+
+      buildInputs = [ unzip ];
+      phases = [ "installPhase" ];
+
+      installPhase = ''
+        dropinDir="$out/eclipse/dropins/${name}"
+        mkdir -p $dropinDir/features/${javaName}_${version}
+        unzip ${srcFeature} -d $dropinDir/features/${javaName}_${version}
+
+        mkdir -p $dropinDir/plugins
+        cp -v ${srcPlugin} $dropinDir/plugins/${javaName}_${version}.jar
+      '';
+
+    };
+
+in {
+
+  anyedittools = buildEclipsePlugin rec {
+    name = "anyedit-${version}";
+    version = "2.4.15.201504172030";
+    javaName = "de.loskutov.anyedit.AnyEditTools";
+
+    srcFeature = fetchurl {
+      url = "http://andrei.gmxhome.de/eclipse/features/AnyEditTools_${version}.jar";
+      sha256 = "19hbwgqn02ghflbcp5cw3qy203mym5kwgzq4xrn0xcl8ckl5s2pp";
+    };
+
+    srcPlugin = fetchurl {
+      url = "http://dl.bintray.com/iloveeclipse/plugins/${javaName}_${version}.jar";
+      sha256 = "1i3ghf2mhdfhify30hlyxqmyqcp40pkd5zhsiyg6finn4w81sxv2";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = http://andrei.gmxhome.de/anyedit/;
+      description = "Adds new tools to the context menu of text-based editors";
+      license = licenses.epl10;
+      platforms = platforms.all;
+      maintainers = [ maintainers.rycee ];
+    };
+  };
+
+}

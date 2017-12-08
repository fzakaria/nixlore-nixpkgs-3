From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gpredict: init at 1.3
Date: Fri, 08 Dec 2017 04:44:05 +0000
Message-ID: <32436.patch.607adb6bed53@nixpkgs.nixlore.dev>
In-Reply-To: <32436@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436/commits/607adb6bed53f500dfc048445c376c922cf901fc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/gpredict/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/science/astronomy/gpredict/default.nix

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
new file mode 100644
index 000000000000..568fc0f832dc
--- /dev/null
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, pkgconfig 
+, gtk2-x11, glib, curl, goocanvas, intltool  
+} : 
+
+let
+  version = "1.3";
+in 
+  stdenv.mkDerivation {
+    name = "gpredict-${version}";
+
+    src = fetchurl {
+      url = "https://sourceforge.net/projects/gpredict/files/Gpredict/${version}/gpredict-${version}.tar.gz";
+      sha256 = "18ym71r2f5mwpnjcnrpwrk3py2f6jlqmj8hzp89wbcm1ipnvxxmh";
+    };
+
+    buildInputs = [ curl glib gtk2-x11 goocanvas intltool ];
+    nativeBuildInputs = [ pkgconfig ];
+
+    meta = with stdenv.lib; {
+      description = "Real time satellite tracking and orbit prediction";
+      longDescription = ''
+	      Gpredict is a real time satellite tracking and orbit prediction program
+        written using the Gtk+ widgets. Gpredict is targetted mainly towards ham radio
+        operators but others interested in satellite tracking may find it useful as
+        well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
+        NORAD Keplerian elements.
+      '';
+      license = lincences.gpl2;
+      platforms = platforms.linux;
+      homepage = "https://sourceforge.net/projects/gpredict/";
+      maintainers = maintainers.markuskowa;
+    };
+  }
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 315837087ed8..20e14df1b957 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2391,6 +2391,8 @@ with pkgs;
 
   gpodder = callPackage ../applications/audio/gpodder { };
 
+  gpredict = callPackage ../applications/science/astronomy/gpredict { };
+
   gptfdisk = callPackage ../tools/system/gptfdisk { };
 
   grafx2 = callPackage ../applications/graphics/grafx2 {};

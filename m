From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] geogebra: init at 5.0.264.0
Date: Sun, 31 Jul 2016 12:40:45 +0000
Message-ID: <17400.patch.a9a4ce112767@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/a9a4ce112767ed2831c57a44de51d4453d89017e
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/builder.sh          | 22 ++++++++++++++
 .../science/math/geogebra/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/science/math/geogebra/builder.sh
 create mode 100644 pkgs/applications/science/math/geogebra/default.nix

diff --git a/pkgs/applications/science/math/geogebra/builder.sh b/pkgs/applications/science/math/geogebra/builder.sh
new file mode 100644
index 000000000000..14591a6e892e
--- /dev/null
+++ b/pkgs/applications/science/math/geogebra/builder.sh
@@ -0,0 +1,22 @@
+source $stdenv/setup
+
+installPhase() {
+
+	install -dm755 "${out}/share/geogebra"
+	install "geogebra/"* -t "${out}/share/geogebra/"
+
+#	install -Dm644 "${srcdir}/geogebra.desktop" "${pkgdir}/usr/share/applications/geogebra.desktop"
+#	install -Dm644 "${srcdir}/geogebra-logo.svg" "${pkgdir}/usr/share/icons/hicolor/scalable/apps/geogebra.svg"
+	mkdir "$out/bin"
+
+	cat <<EOF > $out/bin/geogebra
+#! $SHELL
+export GG_PATH="$out/share/geogebra"
+export JAVACMD="$jre/bin/java"
+
+exec "\$GG_PATH/geogebra" "\$@"
+EOF
+
+	chmod +x "$out/bin/geogebra"
+}
+genericBuild
diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
new file mode 100644
index 000000000000..2640fd457cc5
--- /dev/null
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, jre}:
+
+let
+  version = "5.0.264.0";
+in
+  stdenv.mkDerivation {
+    name = "geogebra-${version}";
+    inherit version;
+
+    builder = ./builder.sh;
+
+        src = fetchurl {
+          url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
+      sha256 = "da96e1c9a10fd066a1814937993809a8c964f6f2ca1660246f823eb0afe5ee52";
+    };
+
+    inherit jre;
+
+    meta = {
+      description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
+      longDescription = ''
+      Dynamic mathematics software for all levels of education that brings
+      together geometry, algebra, spreadsheets, graphing, statistics and
+      calculus in one easy-to-use package.
+      '';
+      homepage = https://www.geogebra.org/;
+      license = "free";
+      platforms = stdenv.lib.platforms.all;
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac96ea3448fc..14afd2c39420 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16825,6 +16825,8 @@ in
 
   gap = callPackage ../applications/science/math/gap { };
 
+  geogebra = callPackage ../applications/science/math/geogebra {};
+
   maxima = callPackage ../applications/science/math/maxima { };
 
   wxmaxima = callPackage ../applications/science/math/wxmaxima { wxGTK = wxGTK30; };

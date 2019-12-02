From: "vxid" <maxime.treca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uw-ttyp0: init at 1.3
Date: Mon, 02 Dec 2019 23:19:51 +0000
Message-ID: <74864.patch.2fd702c5ed47@nixpkgs.nixlore.dev>
In-Reply-To: <74864@nixpkgs.nixlore.dev>
References: <74864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74864/commits/2fd702c5ed47c9857a42f85f72d1a3ec8767e192
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/uw-ttyp0/default.nix | 30 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/fonts/uw-ttyp0/default.nix

diff --git a/pkgs/data/fonts/uw-ttyp0/default.nix b/pkgs/data/fonts/uw-ttyp0/default.nix
new file mode 100644
index 000000000000..f7cb723a0533
--- /dev/null
+++ b/pkgs/data/fonts/uw-ttyp0/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, perl, fetchurl, bdftopcf, mkfontdir, mkfontscale }:
+
+stdenv.mkDerivation rec {
+  version = "1.3";
+  name = "uw-ttyp0-${version}";
+
+  src = fetchurl {
+    url = "https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/${name}.tar.gz";
+    sha256 = "1vp053bwv8sr40p3pn4sjaiq570zp7knh99z9ynk30v7ml4cz2i8";
+  };
+
+  nativeBuildInputs = [ perl mkfontdir bdftopcf ];
+
+  postConfigure =
+    ''
+    echo "COPYTO AccStress PApostropheAscii" >> VARIANTS.dat
+    echo "COPYTO PAmComma AccGraveAscii" >> VARIANTS.dat
+    echo "COPYTO Digit0Slashed Digit0" >> VARIANTS.dat
+    echo "COPYTO MTilde AccTildeAscii" >> VARIANTS.dat
+    echo "COPYTO Space SpaceNoBreak" >> VARIANTS.dat
+    echo "COPYTO PHyphenMinus PHyphenSoft" >> VARIANTS.dat
+    '';
+
+  meta = with stdenv.lib; {
+    description = "Monospace Bitmap Screen Fonts for X11";
+    homepage = https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/;
+    downloadPage = https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1730e1436cc4..74d0ef3a6f10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17713,6 +17713,8 @@ in
 
   unscii = callPackage ../data/fonts/unscii { };
 
+  uw-ttyp0 = callPackage ../data/fonts/uw-ttyp0 { };
+
   vanilla-dmz = callPackage ../data/icons/vanilla-dmz { };
 
   vdrsymbols = callPackage ../data/fonts/vdrsymbols { };

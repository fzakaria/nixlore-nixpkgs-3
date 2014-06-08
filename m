From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Moved kochi-mincho and kochi-gothic back into one package.
Date: Sun, 08 Jun 2014 17:51:20 +0000
Message-ID: <2871.patch.f5b5df830cdf@nixpkgs.nixlore.dev>
In-Reply-To: <2871@nixpkgs.nixlore.dev>
References: <2871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2871/commits/f5b5df830cdf506cca1a8a6b17cc1ea1b775d788
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/kochi-gothic/default.nix     | 35 ----------------
 pkgs/data/fonts/kochi-mincho/default.nix     | 35 ----------------
 pkgs/data/fonts/kochi-substitute/default.nix | 43 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +-
 4 files changed, 44 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/data/fonts/kochi-gothic/default.nix
 delete mode 100644 pkgs/data/fonts/kochi-mincho/default.nix
 create mode 100644 pkgs/data/fonts/kochi-substitute/default.nix

diff --git a/pkgs/data/fonts/kochi-gothic/default.nix b/pkgs/data/fonts/kochi-gothic/default.nix
deleted file mode 100644
index 9c36da36bf6e..000000000000
--- a/pkgs/data/fonts/kochi-gothic/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, fetchurl, dpkg }:
-
-let version = "20030809";
-in
-stdenv.mkDerivation {
-  name = "kochi-gothic-${version}";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${version}-15_all.deb";
-    sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";
-  };
-
-  buildInputs = [ dpkg ];
-
-  unpackCmd = ''
-    dpkg-deb --fsys-tarfile $src | tar xf - ./usr/share/fonts/truetype/kochi/kochi-gothic-subst.ttf
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp ./share/fonts/truetype/kochi/kochi-gothic-subst.ttf $out/share/fonts/truetype/
-  '';
-
-  meta = {
-    description = "Japanese font, a free replacement for MS Gothic.";
-    longDescription = ''
-      Kochi Gothic was developed as a free replacement for the MS Gothic 
-      font from Microsoft. This is the Debian version of Kochi Gothic, which
-      removes some non-free glyphs that were added from the naga10 font.
-    '';
-    homepage = http://sourceforge.jp/projects/efont/;
-    license = stdenv.lib.licenses.wadalab;
-    maintainers = [ stdenv.lib.maintainers.auntie ];
-  };
-}
diff --git a/pkgs/data/fonts/kochi-mincho/default.nix b/pkgs/data/fonts/kochi-mincho/default.nix
deleted file mode 100644
index 2f31b85220b9..000000000000
--- a/pkgs/data/fonts/kochi-mincho/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, fetchurl, dpkg }:
-
-let version = "20030809";
-in
-stdenv.mkDerivation {
-  name = "kochi-mincho-${version}";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${version}-15_all.deb";
-    sha256 = "91ce6c993a3a0f77ed85db76f62ce18632b4c0cbd8f864676359a17ae5e6fa3c";
-  };
-
-  buildInputs = [ dpkg ];
-
-  unpackCmd = ''
-    dpkg-deb --fsys-tarfile $src | tar xf - ./usr/share/fonts/truetype/kochi/kochi-mincho-subst.ttf
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp ./share/fonts/truetype/kochi/kochi-mincho-subst.ttf $out/share/fonts/truetype/
-  '';
-
-  meta = {
-    description = "Japanese font, a free replacement for MS Mincho.";
-    longDescription = ''
-      Kochi Mincho was developed as a free replacement for the MS Mincho 
-      font from Microsoft. This is the Debian version of Kochi Mincho, which
-      removes some non-free glyphs that were added from the naga10 font.
-    '';
-    homepage = http://sourceforge.jp/projects/efont/;
-    license = stdenv.lib.licenses.wadalab;
-    maintainers = [ stdenv.lib.maintainers.auntie ];
-  };
-}
diff --git a/pkgs/data/fonts/kochi-substitute/default.nix b/pkgs/data/fonts/kochi-substitute/default.nix
new file mode 100644
index 000000000000..eceebf52912c
--- /dev/null
+++ b/pkgs/data/fonts/kochi-substitute/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, dpkg }:
+
+let version = "20030809";
+in
+stdenv.mkDerivation {
+  name = "kochi-substitute-${version}";
+
+  src = fetchurl {
+    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${version}-15_all.deb";
+    sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";
+  };
+
+  src2 = fetchurl {
+    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${version}-15_all.deb";
+    sha256 = "91ce6c993a3a0f77ed85db76f62ce18632b4c0cbd8f864676359a17ae5e6fa3c";
+  };
+
+  buildInputs = [ dpkg ];
+
+  unpackCmd = ''
+    dpkg-deb --fsys-tarfile $src | tar xf - ./usr/share/fonts/truetype/kochi/kochi-gothic-subst.ttf
+    dpkg-deb --fsys-tarfile $src2 | tar xf - ./usr/share/fonts/truetype/kochi/kochi-mincho-subst.ttf
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp ./share/fonts/truetype/kochi/kochi-gothic-subst.ttf $out/share/fonts/truetype/
+    cp ./share/fonts/truetype/kochi/kochi-mincho-subst.ttf $out/share/fonts/truetype/
+  '';
+
+  meta = {
+    description = "Japanese font, a free replacement for MS Gothic and MS Mincho.";
+    longDescription = ''
+      Kochi Gothic was developed as a free replacement for the MS Gothic and
+      MS Mincho fonts from Microsoft. These are the Debian versions of the
+      fonts, which remove some non-free glyphs that were added from the naga10
+      font.
+    '';
+    homepage = http://sourceforge.jp/projects/efont/;
+    license = stdenv.lib.licenses.wadalab;
+    maintainers = [ stdenv.lib.maintainers.auntie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6aaa84f6191..3be9de80fc1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7789,9 +7789,7 @@ let
 
   junicode = callPackage ../data/fonts/junicode { };
 
-  kochi-gothic = callPackage ../data/fonts/kochi-gothic {};
-
-  kochi-mincho = callPackage ../data/fonts/kochi-mincho {};
+  kochi-substitute = callPackage ../data/fonts/kochi-substitute {};
 
   liberation_ttf = callPackage ../data/fonts/redhat-liberation-fonts { };
 

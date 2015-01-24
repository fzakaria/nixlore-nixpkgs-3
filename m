From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rename to default.nix
Date: Sat, 24 Jan 2015 22:12:44 +0000
Message-ID: <5940.patch.b80847b3e552@nixpkgs.nixlore.dev>
In-Reply-To: <5940@nixpkgs.nixlore.dev>
References: <5940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5940/commits/b80847b3e5520a44574d36f35b59987fb681bb78
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 65 +++++++++++++++++++
 .../applications/office/mendeley/mendeley.nix | 65 -------------------
 2 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/applications/office/mendeley/default.nix
 delete mode 100644 pkgs/applications/office/mendeley/mendeley.nix

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
new file mode 100644
index 000000000000..0ef157f82b06
--- /dev/null
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -0,0 +1,65 @@
+{ fetchurl, stdenv, dpkg, makeWrapper, which
+,gcc, xlibs, qt4, zlib
+, ...}:
+
+assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
+
+let
+  arch32 = "i686-linux";
+  arch64 = "x86_64-linux";
+
+  arch = if stdenv.system == arch32
+    then "i386"
+    else "amd64";
+
+  shortVersion = "1.13.1-stable";
+
+  version = "${shortVersion}_${arch}";
+
+  url = "http://desktop-download.mendeley.com/download/apt/pool/main/m/mendeleydesktop/mendeleydesktop_${version}.deb";
+  sha256 = if stdenv.system == arch32
+    then "21491da1608daf58da23e7e5eb7619b494b10192acc0f81575daff2a38720f50"
+    else "8db101b26dd2978e991421260a2e55d849014f64005930b2528080bbbaa78600";
+
+  deps = [
+    gcc.gcc
+    qt4
+    xlibs.libX11
+    zlib
+  ];
+
+in
+
+stdenv.mkDerivation {
+  name = "mendeley-${version}";
+
+  src = fetchurl {
+    url = url;
+    sha256 = sha256;
+  };
+
+  buildInputs = [ dpkg makeWrapper which ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+    mv $out/opt/mendeleydesktop/{bin,lib,plugins,share} $out
+
+    interpreter=$(patchelf --print-interpreter $(readlink -f $(which patchelf)))
+    patchelf --set-interpreter $interpreter $out/bin/mendeleydesktop
+
+    librarypath="${stdenv.lib.makeLibraryPath deps}:$out/lib:$out/lib/qt"
+    wrapProgram $out/bin/mendeleydesktop --prefix LD_LIBRARY_PATH : "$librarypath"
+  '';
+
+  dontStrip = true;
+  dontPatchElf = true;
+
+  meta = {
+    homepage = http://www.mendeley.com;
+    description = "A reference manager and academic social network";
+    license = stdenv.lib.licenses.unfree;
+  };
+
+}
diff --git a/pkgs/applications/office/mendeley/mendeley.nix b/pkgs/applications/office/mendeley/mendeley.nix
deleted file mode 100644
index 0ef157f82b06..000000000000
--- a/pkgs/applications/office/mendeley/mendeley.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ fetchurl, stdenv, dpkg, makeWrapper, which
-,gcc, xlibs, qt4, zlib
-, ...}:
-
-assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
-
-let
-  arch32 = "i686-linux";
-  arch64 = "x86_64-linux";
-
-  arch = if stdenv.system == arch32
-    then "i386"
-    else "amd64";
-
-  shortVersion = "1.13.1-stable";
-
-  version = "${shortVersion}_${arch}";
-
-  url = "http://desktop-download.mendeley.com/download/apt/pool/main/m/mendeleydesktop/mendeleydesktop_${version}.deb";
-  sha256 = if stdenv.system == arch32
-    then "21491da1608daf58da23e7e5eb7619b494b10192acc0f81575daff2a38720f50"
-    else "8db101b26dd2978e991421260a2e55d849014f64005930b2528080bbbaa78600";
-
-  deps = [
-    gcc.gcc
-    qt4
-    xlibs.libX11
-    zlib
-  ];
-
-in
-
-stdenv.mkDerivation {
-  name = "mendeley-${version}";
-
-  src = fetchurl {
-    url = url;
-    sha256 = sha256;
-  };
-
-  buildInputs = [ dpkg makeWrapper which ];
-
-  unpackPhase = "true";
-
-  installPhase = ''
-    dpkg-deb -x $src $out
-    mv $out/opt/mendeleydesktop/{bin,lib,plugins,share} $out
-
-    interpreter=$(patchelf --print-interpreter $(readlink -f $(which patchelf)))
-    patchelf --set-interpreter $interpreter $out/bin/mendeleydesktop
-
-    librarypath="${stdenv.lib.makeLibraryPath deps}:$out/lib:$out/lib/qt"
-    wrapProgram $out/bin/mendeleydesktop --prefix LD_LIBRARY_PATH : "$librarypath"
-  '';
-
-  dontStrip = true;
-  dontPatchElf = true;
-
-  meta = {
-    homepage = http://www.mendeley.com;
-    description = "A reference manager and academic social network";
-    license = stdenv.lib.licenses.unfree;
-  };
-
-}

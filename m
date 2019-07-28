From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librecad-git: add -git version that supports qt5
Date: Sun, 28 Jul 2019 19:24:10 +0000
Message-ID: <65523.patch.4cb3df4f7b9b@nixpkgs.nixlore.dev>
In-Reply-To: <65523@nixpkgs.nixlore.dev>
References: <65523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65523/commits/4cb3df4f7b9b6c8ef9c7bc532d9b74c50a6a0726
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/librecad/git.nix | 45 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/librecad/git.nix

diff --git a/pkgs/applications/misc/librecad/git.nix b/pkgs/applications/misc/librecad/git.nix
new file mode 100644
index 000000000000..70b751b9b888
--- /dev/null
+++ b/pkgs/applications/misc/librecad/git.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchgit, qt5, muparser, which, boost, pkgconfig }:
+
+let
+  # master as of 2019-07-28
+  rev = "10d502db66527ea64a2a012add2e57059e2409f0";
+in
+stdenv.mkDerivation rec {
+  name = "librecad-git-${rev}";
+
+  src = fetchgit {
+    url = https://github.com/LibreCAD/LibreCAD;
+    inherit rev;
+    sha256 = "0172xgrnr7q3xlnjvq6rxyby9bjbc3vp9g2bgdvw3dsq3fqxyii3";
+  };
+
+  patchPhase = ''
+    sed -i -e s,/bin/bash,`type -P bash`, scripts/postprocess-unix.sh
+    sed -i -e s,/usr/share,$out/share, librecad/src/lib/engine/rs_system.cpp
+  '';
+
+  qmakeFlags = [ "MUPARSER_DIR=${muparser}" "BOOST_DIR=${boost.dev}" ];
+
+  installPhase = ''
+    install -m 555 -D unix/librecad $out/bin/librecad
+    install -m 444 -D desktop/librecad.desktop $out/share/applications/librecad.desktop
+    install -m 444 -D desktop/librecad.sharedmimeinfo $out/share/mime/packages/librecad.xml
+    install -m 444 -D desktop/graphics_icons_and_splash/Icon\ LibreCAD/Icon_Librecad.svg \
+      $out/share/icons/hicolor/scalable/apps/librecad.svg
+    cp -R unix/resources $out/share/librecad
+  '';
+
+  buildInputs = [ qt5.qtbase qt5.qtsvg muparser which boost ];
+  nativeBuildInputs = [ pkgconfig qt5.qmake ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A 2D CAD package based upon Qt";
+    homepage = https://librecad.org;
+    repositories.git = git://github.com/LibreCAD/LibreCAD.git;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [ ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cee9ced81b7..22851fea5790 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18976,6 +18976,7 @@ in
   libowfat = callPackage ../development/libraries/libowfat { };
 
   librecad = callPackage ../applications/misc/librecad { };
+  librecad-git = callPackage ../applications/misc/librecad/git.nix { };
 
   libreoffice = hiPrio libreoffice-still;
   libreoffice-unwrapped = libreoffice.libreoffice;

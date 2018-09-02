From: "ash lea" <ashlea@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roccat-tools: init at 5.7.0
Date: Sun, 02 Sep 2018 21:25:15 +0000
Message-ID: <45959.patch.5046699bfedf@nixpkgs.nixlore.dev>
In-Reply-To: <45959@nixpkgs.nixlore.dev>
References: <45959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45959/commits/5046699bfedfdc2d84039e3a5d58ed45fcffbbd2
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../misc/roccat-tools/default.nix             | 38 +++++++++++++++++++
 .../misc/roccat-tools/libgaminggear.nix       | 32 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 77 insertions(+)
 create mode 100644 pkgs/applications/misc/roccat-tools/default.nix
 create mode 100644 pkgs/applications/misc/roccat-tools/libgaminggear.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6356c0c7cefe..f76fe02a8464 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -346,6 +346,11 @@
     github = "ashgillman";
     name = "Ashley Gillman";
   };
+  ashkitten = {
+    email = "ashlea@protonmail.com";
+    github = "ashkitten";
+    name = "ash lea";
+  };
   aske = {
     email = "aske@fmap.me";
     github = "aske";
diff --git a/pkgs/applications/misc/roccat-tools/default.nix b/pkgs/applications/misc/roccat-tools/default.nix
new file mode 100644
index 000000000000..581a53c2ef31
--- /dev/null
+++ b/pkgs/applications/misc/roccat-tools/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, callPackage, fetchurl, pkgconfig, cmake, pcre, gtk2, gtk3, dbus-glib, libgudev, lua5_1 }:
+
+let
+  libgaminggear = callPackage ./libgaminggear.nix {};
+in
+  stdenv.mkDerivation rec {
+  name = "roccat-tools-${version}";
+  version = "5.7.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/roccat/${name}.tar.bz2";
+    sha256 = "15gxplcm62167xhk65k8v6gg3j6jr0c5a64wlz72y1vfq0ai7qm6";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libgaminggear cmake pcre gtk2 gtk3 dbus-glib libgudev lua5_1 ];
+
+  patchPhase = ''
+    substituteInPlace roccateventhandler/CMakeLists.txt --replace '/etc/xdg' "$out/etc/xdg"
+    substituteInPlace libroccat/roccat_helper.c --replace '"/", "/var", "lib"' 'g_get_user_config_dir()'
+  '';
+
+  cmakeFlags = [
+    "-DLIBDIR=lib"
+    "-DUDEVDIR=lib/udev"
+    "-DLUA_FIND_VERSION=5.1"
+    "-DLUA_FIND_VERSION_EXACT=1"
+    "-DCMAKE_MODULE_PATH=${libgaminggear}/lib/cmake"
+  ];
+
+  meta = {
+    description = "Userland tools for roccat devices";
+    homepage = http://roccat.sourceforge.net;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ashkitten ];
+  };
+}
diff --git a/pkgs/applications/misc/roccat-tools/libgaminggear.nix b/pkgs/applications/misc/roccat-tools/libgaminggear.nix
new file mode 100644
index 000000000000..47e13bc1c456
--- /dev/null
+++ b/pkgs/applications/misc/roccat-tools/libgaminggear.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, pkgconfig, cmake, pcre, gtk2, gtk3, libcanberra, libnotify, sqlite }:
+
+stdenv.mkDerivation rec {
+    name = "libgaminggear-${version}";
+    version = "0.15.1";
+
+    src = fetchurl {
+        url = "mirror://sourceforge/libgaminggear/${name}.tar.bz2";
+        sha256 = "0jf5i1iv8j842imgiixbhwcr6qcwa93m27lzr6gb01ri5v35kggz";
+    };
+
+    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = [ cmake pcre gtk2 gtk3 libcanberra libnotify sqlite ];
+
+    patchPhase = ''
+        substituteInPlace configuration/FindGAMINGGEAR.cmake.in --replace '@GFX_PLUGIN_DIR@' 'lib/gaminggear_plugins'
+    '';
+
+    cmakeFlags = [
+        "-DINSTALL_LIBDIR=lib"
+        "-DINSTALL_CMAKE_MODULESDIR=lib/cmake"
+        "-DINSTALL_PKGCONFIGDIR=lib/pkgconfig"
+    ];
+
+    meta = {
+        description = "Supplementary libraries for roccat-tools";
+        homepage = http://roccat.sourceforge.net;
+        license = stdenv.lib.licenses.gpl2;
+        platforms = stdenv.lib.platforms.linux;
+        maintainers = [ stdenv.lib.maintainers.ashkitten ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e09e89b0b90e..7109838e868e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5004,6 +5004,8 @@ with pkgs;
 
   rlwrap = callPackage ../tools/misc/rlwrap { };
 
+  roccat-tools = callPackage ../applications/misc/roccat-tools { };
+
   rockbox_utility = libsForQt5.callPackage ../tools/misc/rockbox-utility { };
 
   rosegarden = libsForQt5.callPackage ../applications/audio/rosegarden { };

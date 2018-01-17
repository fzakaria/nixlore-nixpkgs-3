From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] anbox: init at 2018-01-06
Date: Wed, 17 Jan 2018 06:13:28 +0000
Message-ID: <33970.patch.f38cff5a22dc@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/f38cff5a22dc19038a62bef4de9b3b1468dcba7e
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/anbox/default.nix          | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/virtualization/anbox/default.nix

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
new file mode 100644
index 000000000000..70ef2a4be3f0
--- /dev/null
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -0,0 +1,75 @@
+{ stdenv, lib, fetchFromGitHub, fetchurl
+, cmake
+, pkgconfig
+
+### Discovered
+, libdrm
+, libpthreadstubs
+, libXdmcp
+, libXdamage
+, SDL2_image
+, python2
+, libproperties-cpp
+, glm
+### From README
+, dbus
+, gmock
+, gtest
+, boost
+, libcap
+, dbus-cpp
+, mesa
+, glib
+, SDL2
+, protobuf
+, protobufc
+, lxc
+
+}:
+let
+    images = {
+        "armhf" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
+        "arm64" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
+        "amd64" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
+    };
+    version = "2018-01-06";
+in
+stdenv.mkDerivation {
+  name = "anbox-${version}";
+
+  src = fetchFromGitHub {
+    owner = "anbox";
+    repo = "anbox";
+    rev = "da3319106e6f568680017592aecdee34f0e407ac";
+    sha256 = "0mgc6gp1km12qnshvsr26zn8bdd9gdix2s9xab594vq06ckznysd";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [
+    dbus dbus.lib dbus-cpp gmock gtest boost
+    libcap mesa glib SDL2 SDL2_image
+    protobuf protobufc lxc libdrm
+    libpthreadstubs libXdmcp libXdamage
+    python2 libproperties-cpp glm
+  ];
+
+  patchPhase = ''
+    sed -i '/GMock/d' CMakeLists.txt
+
+    sed -i '1c#!python' scripts/gen-emugl-entries.py
+    sed -i 's/native()/native_handle()/g' src/anbox/network/base_socket_messenger.cpp
+
+    sed -i '/tests/d' CMakeLists.txt
+    patchShebangs scripts
+    # source/src/anbox/runtime.cpp:56:16:
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-narrowing"
+  '';
+
+  meta = {
+    description = "Android containerization layer";
+    homepage = "https://anbox.io/";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ lukeadams ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f83ef8453a4..c7a6f09edb02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -456,6 +456,10 @@ with pkgs;
 
   analog = callPackage ../tools/admin/analog {};
 
+  anbox = callPackage ../applications/virtualization/anbox {
+    boost = boost15x;
+  };
+
   ansifilter = callPackage ../tools/text/ansifilter {};
 
   apktool = callPackage ../development/tools/apktool {

From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] seadrive-gui: init at 1.0.7
Date: Mon, 12 Aug 2019 20:14:22 +0000
Message-ID: <66540.patch.7414b7d7a913@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/7414b7d7a9131440833c0f63e05af73a2a74e633
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seadrive-gui/default.nix       | 56 +++++++++++++++++++
 .../seadrive-gui/fix_webkit_webengine.patch   | 12 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/networking/seadrive-gui/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
new file mode 100644
index 000000000000..25d1315f6b9b
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -0,0 +1,56 @@
+{ cmake
+, fetchFromGitHub
+, pkgconfig
+, stdenv
+# Package dependencies
+, jansson
+, libsearpc
+, libselinux
+, libsepol
+, libuuid
+, pcre
+, qtbase
+, qttools
+, qtwebengine
+, seadrive-daemon
+, sqlite
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seadrive-gui";
+  version = "1.0.7";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1dm7f2d631rjlhhvfnsvm8p749gqrcvjpqxi5gbhfq4hxbbn5xmd";
+  };
+
+  patches = [ ./fix_webkit_webengine.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+  ];
+  buildInputs = [
+    libsearpc
+    libselinux
+    libsepol
+    libuuid # Satisfies the 'mount' package requirement. Contains 'mount.pc'
+    pcre
+    qttools
+    qtwebengine
+    seadrive-daemon
+  ];
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  meta = {
+    homepage = https://github.com/haiwen/seadrive-gui;
+    description = "GUI part of Seafile drive";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch b/pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch
new file mode 100644
index 000000000000..6b4a773b3e2b
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-gui/fix_webkit_webengine.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c952008..f4afb47 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -181,6 +181,7 @@ ENDIF()
+ 
+ SET(USE_QT_LIBRARIES
+     Core Gui Widgets LinguistTools Network Test
++    ${WEBKIT_NAME} ${WEBKIT_WIDGETS_NAME}
+     )
+ 
+ IF (${CMAKE_SYSTEM_NAME} MATCHES "Linux")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f97ad6c0768..9fe6df154670 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20277,6 +20277,8 @@ in
 
   seadrive-daemon = callPackage ../applications/networking/seadrive-daemon { };
   
+  seadrive-gui = libsForQt5.callPackage ../applications/networking/seadrive-gui { };
+
   seafile-client = libsForQt5.callPackage ../applications/networking/seafile-client { };
 
   seeks = callPackage ../tools/networking/p2p/seeks {

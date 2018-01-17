From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] dbus-cpp: init at 5.0.0
Date: Wed, 17 Jan 2018 06:13:25 +0000
Message-ID: <33970.patch.e7f620c38e15@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/e7f620c38e155e359df48a6c7c825611ef96ac3e
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/dbus-cpp/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/dbus-cpp/default.nix

diff --git a/pkgs/development/libraries/dbus-cpp/default.nix b/pkgs/development/libraries/dbus-cpp/default.nix
new file mode 100644
index 000000000000..1a707d50bdee
--- /dev/null
+++ b/pkgs/development/libraries/dbus-cpp/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl
+, dbus
+, boost
+, cmake
+, pkgconfig
+, libxml2
+, lcov
+, gmock
+, libprocess-cpp
+, libproperties-cpp
+}:
+
+stdenv.mkDerivation rec {
+  name = "dbus-cpp-${version}";
+  version = "5.0.0";
+
+  src = fetchurl {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/dbus-cpp_5.0.0+16.10.20160809.orig.tar.gz";
+    sha256 = "1d0k65yfaxwvmskrcl3li5g0ylaj0k9sz2n19l7q5qlrl33v5lrf";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ dbus dbus.dev boost libxml2 lcov gmock libprocess-cpp libproperties-cpp];
+  sourceRoot = ".";
+  cmakeFlags = [
+    "-DDBUS_CPP_VERSION_MAJOR=5"
+    "-DDBUS_CPP_VERSION_MINOR=0"
+    "-DDBUS_CPP_VERSION_PATCH=0"
+  ];
+
+  patchPhase = ''
+    truncate -s 0 tests/CMakeLists.txt
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://dbus-cplusplus.sourceforge.net;
+    description = "C++ API for D-BUS";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.goibhniu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2d5bb5d22e1..12245e914440 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8263,6 +8263,7 @@ with pkgs;
   db62 = callPackage ../development/libraries/db/db-6.2.nix { };
 
   dbus = callPackage ../development/libraries/dbus { };
+  dbus-cpp  = callPackage ../development/libraries/dbus-cpp {boost = boost15x; };
   dbus_cplusplus  = callPackage ../development/libraries/dbus-cplusplus { };
   dbus_glib       = callPackage ../development/libraries/dbus-glib { };
   dbus_java       = callPackage ../development/libraries/java/dbus-java { };

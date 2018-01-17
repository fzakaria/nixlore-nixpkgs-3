From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] libprocess-cpp: init at 3.0.1
Date: Wed, 17 Jan 2018 06:13:26 +0000
Message-ID: <33970.patch.52d64fd17de0@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/52d64fd17de080b405fe75adf6c93cd1b45330ee
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libprocess-cpp/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/libprocess-cpp/default.nix

diff --git a/pkgs/development/libraries/libprocess-cpp/default.nix b/pkgs/development/libraries/libprocess-cpp/default.nix
new file mode 100644
index 000000000000..331a16092611
--- /dev/null
+++ b/pkgs/development/libraries/libprocess-cpp/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl
+, boost
+, cmake
+, pkgconfig
+, libproperties-cpp
+}:
+
+stdenv.mkDerivation rec {
+  name = "libprocess-cpp-${version}";
+  version = "3.0.1";
+
+  src = fetchurl {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/process-cpp_3.0.1.orig.tar.gz";
+    sha256 = "0ssap5i0y8qqkzcwh6bg0mybdr4gqg075if9j5vgblwr9qw3vl9k";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [  boost libproperties-cpp ];
+  #sourceRoot = ".";
+  patchPhase = ''
+    truncate -s 0 tests/CMakeLists.txt
+  '';
+  meta = with stdenv.lib; {
+    homepage = http://dbus-cplusplus.sourceforge.net;
+    description = "C++ API for D-BUS";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.goibhniu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12245e914440..09b198570fa2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8264,6 +8264,7 @@ with pkgs;
 
   dbus = callPackage ../development/libraries/dbus { };
   dbus-cpp  = callPackage ../development/libraries/dbus-cpp {boost = boost15x; };
+  libprocess-cpp  = callPackage ../development/libraries/libprocess-cpp  {boost = boost15x; };
   dbus_cplusplus  = callPackage ../development/libraries/dbus-cplusplus { };
   dbus_glib       = callPackage ../development/libraries/dbus-glib { };
   dbus_java       = callPackage ../development/libraries/java/dbus-java { };

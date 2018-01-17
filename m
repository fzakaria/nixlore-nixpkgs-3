From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] libproperties-cpp: init at 0.0.1
Date: Wed, 17 Jan 2018 06:13:27 +0000
Message-ID: <33970.patch.6b04f8552d68@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/6b04f8552d6864e2a2b653f1fe2eedce0354bea6
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libproperties-cpp/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/libproperties-cpp/default.nix

diff --git a/pkgs/development/libraries/libproperties-cpp/default.nix b/pkgs/development/libraries/libproperties-cpp/default.nix
new file mode 100644
index 000000000000..6bfd31a6b1f5
--- /dev/null
+++ b/pkgs/development/libraries/libproperties-cpp/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl
+, cmake
+, pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  name = "libproperties-cpp-${version}";
+  version = "0.0.1";
+
+  src = fetchurl {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/properties-cpp_0.0.1+14.10.20140730.orig.tar.gz";
+    sha256 = "08vjyv7ibn6jh2ikj5v48kjpr3n6hlkp9qlvdn8r0vpiwzah0m2w";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [    ];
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
index 09b198570fa2..4f83ef8453a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8264,6 +8264,7 @@ with pkgs;
 
   dbus = callPackage ../development/libraries/dbus { };
   dbus-cpp  = callPackage ../development/libraries/dbus-cpp {boost = boost15x; };
+  libproperties-cpp  = callPackage ../development/libraries/libproperties-cpp  { };
   libprocess-cpp  = callPackage ../development/libraries/libprocess-cpp  {boost = boost15x; };
   dbus_cplusplus  = callPackage ../development/libraries/dbus-cplusplus { };
   dbus_glib       = callPackage ../development/libraries/dbus-glib { };

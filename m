From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarp: 2.3.64 -> 2.3.65
Date: Tue, 24 May 2016 09:47:46 +0000
Message-ID: <15662.patch.d8d9f15f7580@nixpkgs.nixlore.dev>
In-Reply-To: <15662@nixpkgs.nixlore.dev>
References: <15662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15662/commits/d8d9f15f7580ea1aed8227aa3609a4db1d5db5b3
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/yarp/default.nix             | 26 -------------------
 .../science/robotics/yarp/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/yarp/default.nix
 create mode 100644 pkgs/applications/science/robotics/yarp/default.nix

diff --git a/pkgs/applications/science/misc/yarp/default.nix b/pkgs/applications/science/misc/yarp/default.nix
deleted file mode 100644
index 2daf5a4b5c7d..000000000000
--- a/pkgs/applications/science/misc/yarp/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchFromGitHub, pkgconfig, cmake, ace
-}:
-
-stdenv.mkDerivation rec {
-  name = "yarp-${version}";
-  version = "2.3.64";
-  src = fetchFromGitHub {
-    owner = "robotology";
-    repo = "yarp";
-    rev = "v2.3.64";
-    sha256 = "0x9sdc8d6rppzf1kx53w0yjlnmz7h75qv62yd3ls09w3cy7nb5x7";
-  };
-
-  buildInputs = [ cmake ace ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Yet Another Robot Platform";
-    homepage = http://yarp.it;
-    license = stdenv.lib.licenses.lgpl21;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.nico202 ];
-  };
-}
-
diff --git a/pkgs/applications/science/robotics/yarp/default.nix b/pkgs/applications/science/robotics/yarp/default.nix
new file mode 100644
index 000000000000..76ba871c4a1d
--- /dev/null
+++ b/pkgs/applications/science/robotics/yarp/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, pkgconfig, cmake, ace
+}:
+
+stdenv.mkDerivation rec {
+  name = "yarp-${version}";
+  version = "2.3.65";
+  src = fetchFromGitHub {
+    owner = "robotology";
+    repo = "yarp";
+    rev = "v${version}";
+    sha256 = "003n0z1qrd7l8maa98aa49gsfsyy7w8gb2pprlgj92r0drk8zm02";
+  };
+
+  buildInputs = [ cmake ace ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Yet Another Robot Platform";
+    homepage = http://yarp.it;
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.nico202 ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e390c528fce9..28b15a980f89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14734,7 +14734,7 @@ in
 
   pahole = callPackage ../development/tools/misc/pahole {};
 
-  yarp = callPackage ../applications/science/misc/yarp {};
+  yarp = callPackage ../applications/science/robotics/yarp {};
 
   yed = callPackage ../applications/graphics/yed {};
 

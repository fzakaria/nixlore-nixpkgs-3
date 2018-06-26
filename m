From: "Chris Hodapp" <hodapp87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafaray-core: init at v3.3.0
Date: Tue, 26 Jun 2018 13:41:54 +0000
Message-ID: <42613.patch.b2831de441dc@nixpkgs.nixlore.dev>
In-Reply-To: <42613@nixpkgs.nixlore.dev>
References: <42613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42613/commits/b2831de441dcad63784c8e358de9e3d394248853
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/yafaray-core/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/graphics/yafaray-core/default.nix

diff --git a/pkgs/tools/graphics/yafaray-core/default.nix b/pkgs/tools/graphics/yafaray-core/default.nix
new file mode 100644
index 000000000000..a0de144d907e
--- /dev/null
+++ b/pkgs/tools/graphics/yafaray-core/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, opencv, zlib
+, libxml2, freetype, libjpeg, libtiff, swig, openexr
+, ilmbase, boost165
+, withPython ? true, python35
+}:
+
+stdenv.mkDerivation rec {
+
+    name = "yafaray-core-${version}";
+    version = "v3.3.0";
+
+    src = fetchFromGitHub {
+      owner  = "YafaRay";
+      repo   = "Core";
+      rev    = "${version}";
+      sha256 = "04p3nlg1rv617qf8v1nzjl6f0w43rvi8w9j6l6ck4bvl77v6cjp6";
+    };
+
+    preConfigure = ''
+      NIX_CFLAGS_COMPILE+=" -isystem ${ilmbase.dev}/include/OpenEXR"
+    '';
+
+    buildInputs = [
+      cmake pkgconfig boost165 opencv zlib libxml2 freetype libjpeg libtiff
+      swig openexr ilmbase
+    ] ++ stdenv.lib.optional withPython python35;
+
+    meta = with stdenv.lib; {
+      description = "A free, open source raytracer";
+      homepage = http://www.yafaray.org;
+      maintainers = with maintainers; [ hodapp ];
+      license = licenses.lgpl21;
+      platforms = platforms.linux;
+    };
+  }
+
+# TODO: Add optional Ruby support
+# TODO: Add Qt support? (CMake looks for it, but what for?)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cae3fa291da..bf9731879064 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5932,6 +5932,8 @@ with pkgs;
 
   xwinwrap = callPackage ../tools/X11/xwinwrap {};
 
+  yafaray-core = callPackage ../tools/graphics/yafaray-core { };
+
   yaft = callPackage ../applications/misc/yaft { };
 
   yarn = callPackage ../development/tools/yarn  { };

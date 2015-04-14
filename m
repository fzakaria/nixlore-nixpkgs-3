From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added piglit OpenGL test suite
Date: Tue, 14 Apr 2015 04:30:02 +0000
Message-ID: <7371.patch.39ae74e6a7f1@nixpkgs.nixlore.dev>
In-Reply-To: <7371@nixpkgs.nixlore.dev>
References: <7371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7371/commits/39ae74e6a7f1d5b3c0ac03d2531d849aea485da9
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/waffle/default.nix | 24 ++++++++++++
 .../development/tools/misc/piglit/default.nix | 38 +++++++++++++++++++
 .../tools/misc/piglit/hack-for-wrapper.patch  | 13 +++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/libraries/waffle/default.nix
 create mode 100644 pkgs/development/tools/misc/piglit/default.nix
 create mode 100644 pkgs/development/tools/misc/piglit/hack-for-wrapper.patch

diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
new file mode 100644
index 000000000000..e861385db4d8
--- /dev/null
+++ b/pkgs/development/libraries/waffle/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, fetchurl, cmake, libX11, mesa, pkgconfig, udev }:
+
+stdenv.mkDerivation rec {
+  name = "waffle-${version}";
+  version = "1.5.1";
+
+  src = fetchurl {
+    url = "http://www.waffle-gl.org/files/release/waffle-${version}/waffle-${version}.tar.xz";
+    sha256 = "1ai0zqmrpma0zdcpdl20bxz30cxy0jpsb2ghif0lw1hmcn90xayb";
+  };
+
+  buildInputs = [ cmake libX11 mesa pkgconfig udev ];
+
+  # TODO: More API's can be specified here, but I've only tested GLX for now
+  cmakeFlags = "-Dwaffle_has_glx=1";
+
+  meta = with lib; {
+    description = "Library for selecting an OpenGL API and window system at runtime";
+    homepage    = http://www.waffle-gl.org/;
+    license     = licenses.bsd2;
+    maintainers = with maintainers; [ auntie ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/piglit/default.nix b/pkgs/development/tools/misc/piglit/default.nix
new file mode 100644
index 000000000000..89276dfb8325
--- /dev/null
+++ b/pkgs/development/tools/misc/piglit/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, fetchgit, cmake, glproto, libdrm, libpthreadstubs,
+  libX11, libXau, libXdamage, libXdmcp, libXext, libxshmfence, libXxf86vm,
+  makeWrapper, mesa, pkgconfig, python, pythonPackages, udev, waffle }:
+
+stdenv.mkDerivation rec {
+  name = "piglit-${version}";
+  version = "a04c0af968922b694221899d6da5f5a752a304f8";
+
+  src = fetchgit {
+    url = git://anongit.freedesktop.org/git/piglit;
+    rev = "${version}";
+    sha256 = "6989b07fee2b3e716deaf37d948b62b05cfc74f77281a52fdc788b83666071c5";
+  };
+
+  patches = [
+    # The wrapper provided with piglit expects itself to be named 'piglit.py'.
+    # This patch accounts for the fact that wrapProgram will rename that
+    # wrapper script to '.piglit-wrapped'.
+    ./hack-for-wrapper.patch
+  ];
+
+  buildInputs = [ cmake glproto libdrm libpthreadstubs
+    libX11 libXau libXdamage libXdmcp libXext libxshmfence libXxf86vm
+    makeWrapper mesa pkgconfig python udev waffle ];
+  propagatedBuildInputs = with pythonPackages; [ Mako numpy six ];
+
+  postInstall = ''
+    wrapProgram "$out"/bin/piglit --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  meta = with lib; {
+    description = "Test suite for OpenGL implementations";
+    homepage    = http://piglit.freedesktop.org/;
+    license     = with licenses; [ mit gpl2 gpl3 bsd3 ];
+    maintainers = with maintainers; [ auntie ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/piglit/hack-for-wrapper.patch b/pkgs/development/tools/misc/piglit/hack-for-wrapper.patch
new file mode 100644
index 000000000000..5e4eec670480
--- /dev/null
+++ b/pkgs/development/tools/misc/piglit/hack-for-wrapper.patch
@@ -0,0 +1,13 @@
+diff --git a/piglit b/piglit
+index 5ae43e9..7360a99 100755
+--- a/piglit
++++ b/piglit
+@@ -89,7 +89,7 @@ def setup_module_search_path():
+     #       ${prefix}/${libdir}/${script_name}/framework -> Piglit framework module.
+     #
+     abs_bindir = abs_script_dir
+-    script_basename_noext = os.path.splitext(os.path.basename(__file__))[0]
++    script_basename_noext = 'piglit'
+     for libdir in ('lib64', 'lib32', 'lib'):
+         abs_libdir = path.normpath(path.join(abs_bindir, '..', libdir))
+         abs_data_dir = path.join(abs_libdir, script_basename_noext)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766dd90d25a6..ad07e99cd64f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5221,6 +5221,8 @@ let
 
   phantomjs = callPackage ../development/tools/phantomjs { };
 
+  piglit = callPackage ../development/tools/misc/piglit { };
+
   pmccabe = callPackage ../development/tools/misc/pmccabe { };
 
   /* Make pkgconfig always return a nativeDrv, never a proper crossDrv,
@@ -7720,6 +7722,8 @@ let
     libpng = libpng12;
   };
 
+  waffle = callPackage ../development/libraries/waffle { };
+
   wavpack = callPackage ../development/libraries/wavpack { };
 
   wayland = callPackage ../development/libraries/wayland {

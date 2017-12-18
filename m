From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 08:08:25 +0000
Message-ID: <32796.patch.0c30cd13d7a8@nixpkgs.nixlore.dev>
In-Reply-To: <32796@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796/commits/0c30cd13d7a85ff646db5ec3a1a312a4e31015b2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libva-utils/default.nix         | 45 ++++++-----
 pkgs/development/libraries/libva/default.nix  | 70 +++++++++-------
 .../libraries/vaapi-intel/default.nix         | 80 ++++++++++---------
 pkgs/top-level/all-packages.nix               | 23 ++++--
 4 files changed, 128 insertions(+), 90 deletions(-)

diff --git a/pkgs/development/libraries/libva-utils/default.nix b/pkgs/development/libraries/libva-utils/default.nix
index fad721059124..a2d5b2e2c6f3 100644
--- a/pkgs/development/libraries/libva-utils/default.nix
+++ b/pkgs/development/libraries/libva-utils/default.nix
@@ -1,29 +1,36 @@
 { stdenv, lib, fetchFromGitHub, autoreconfHook, pkgconfig
-, libdrm, libva
+, libdrm, libva_1, libva_2
 }:
 
-stdenv.mkDerivation rec {
-  name = "libva-utils-${version}";
-  inherit (libva) version;
+let
+  generic = sha256: vaLib: stdenv.mkDerivation rec {
+    name = "libva-utils-${version}";
+    inherit (vaLib) version;
 
-  src = fetchFromGitHub {
-    owner  = "01org";
-    repo   = "libva-utils";
-    rev    = version;
-    sha256 = "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi";
-  };
+    src = fetchFromGitHub {
+      owner  = "01org";
+      repo   = "libva-utils";
+      rev    = version;
+      sha256 = "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi";
+    };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+    nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
-  buildInputs = [ libdrm libva ];
+    buildInputs = [ libdrm vaLib ];
 
-  enableParallelBuilding = true;
+    enableParallelBuilding = true;
 
-  meta = with stdenv.lib; {
-    description = "VAAPI tools: Video Acceleration API";
-    homepage = http://www.freedesktop.org/wiki/Software/vaapi;
-    license = licenses.mit;
-    maintainers = with maintainers; [ garbas ];
-    platforms = platforms.unix;
+    meta = with stdenv.lib; {
+      description = "VAAPI tools: Video Acceleration API";
+      homepage = http://www.freedesktop.org/wiki/Software/vaapi;
+      license = licenses.mit;
+      maintainers = with maintainers; [ garbas ];
+      platforms = platforms.unix;
+    };
   };
+
+in {
+  # libva-utils 1.8.3 requires libva 2.0.0+
+  libva-utils_1 = generic "0pxd9v783p9zh8a9zyi6kaknsbjd4s6lxcyaqqlrbkn1n4yq96ai" libva_2;
+  libva-utils_2 = generic "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi" libva_2;
 }
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index dca548a6f9d0..5cf8fada21f7 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -1,43 +1,57 @@
 { stdenv, lib, fetchFromGitHub, autoreconfHook, pkgconfig
 , libXext, libdrm, libXfixes, wayland, libffi, libX11
 , mesa_noglu
-, minimal ? true, libva
 }:
 
-stdenv.mkDerivation rec {
-  name = "libva-${lib.optionalString (!minimal) "full-"}${version}";
-  version = "2.0.0";
+let
+  v1Version = "1.8.3";
+  v1Sum = "0zqbk02h4jl5v0b141wmi5375k2yplklmm6hv4c75aarlxr7vgms";
 
-  src = fetchFromGitHub {
-    owner  = "01org";
-    repo   = "libva";
-    rev    = version;
-    sha256 = "1x8rlmv5wfqjz3j87byrxb4d9vp5b4lrrin2fx254nwl3aqy15hy";
-  };
+  v2Version = "2.0.0";
+  v2Sum = "1x8rlmv5wfqjz3j87byrxb4d9vp5b4lrrin2fx254nwl3aqy15hy";
+
+  generic = version: sha256: minimal: stdenv.mkDerivation rec {
+    name = "libva-${lib.optionalString (!minimal) "full-"}${version}";
+
+    src = fetchFromGitHub {
+      owner  = "01org";
+      repo   = "libva";
+      rev    = version;
+      inherit sha256;
+    };
 
-  outputs = [ "dev" "out" ];
+    outputs = [ "dev" "out" ];
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+    nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
-  buildInputs = [ libdrm ]
-    ++ lib.optionals (!minimal) [ libva libX11 libXext libXfixes wayland libffi mesa_noglu ];
-  # TODO: share libs between minimal and !minimal - perhaps just symlink them
+    buildInputs = [ libdrm ]
+      ++ lib.optionals (!minimal) [ libX11 libXext libXfixes wayland libffi mesa_noglu ];
+    # TODO: share libs between minimal and !minimal - perhaps just symlink them
 
-  enableParallelBuilding = true;
+    enableParallelBuilding = true;
 
-  configureFlags = [
-    "--with-drivers-path=${mesa_noglu.driverLink}/lib/dri"
-  ] ++ lib.optionals (!minimal) [ "--enable-glx" ];
+    configureFlags = [
+      "--with-drivers-path=${mesa_noglu.driverLink}/lib/dri"
+    ] ++ lib.optionals (!minimal) [ "--enable-glx" ];
 
-  installFlags = [
-    "dummy_drv_video_ladir=$(out)/lib/dri"
-  ];
+    installFlags = [
+      "dummy_drv_video_ladir=$(out)/lib/dri"
+    ];
 
-  meta = with stdenv.lib; {
-    description = "VAAPI library: Video Acceleration API";
-    homepage = http://www.freedesktop.org/wiki/Software/vaapi;
-    license = licenses.mit;
-    maintainers = with maintainers; [ garbas ];
-    platforms = platforms.unix;
+    passthru = { inherit version; };
+
+    meta = with stdenv.lib; {
+      description = "VAAPI library: Video Acceleration API";
+      homepage = http://www.freedesktop.org/wiki/Software/vaapi;
+      license = licenses.mit;
+      maintainers = with maintainers; [ garbas ];
+      platforms = platforms.unix;
+    };
   };
+
+in {
+  libva_1      = generic v1Version v1Sum true;
+  libva_2      = generic v2Version v2Sum true;
+  libva-full_1 = generic v1Version v1Sum false;
+  libva-full_2 = generic v2Version v2Sum false;
 }
diff --git a/pkgs/development/libraries/vaapi-intel/default.nix b/pkgs/development/libraries/vaapi-intel/default.nix
index edb2a8214dde..1dccf92cdc8e 100644
--- a/pkgs/development/libraries/vaapi-intel/default.nix
+++ b/pkgs/development/libraries/vaapi-intel/default.nix
@@ -1,43 +1,49 @@
 { stdenv, fetchFromGitHub, autoreconfHook, gnum4, pkgconfig, python2
-, intel-gpu-tools, libdrm, libva, libX11, mesa_noglu, wayland, libXext
+, intel-gpu-tools, libdrm, libva-full_1, libva-full_2, libX11, mesa_noglu, wayland, libXext
 }:
 
-stdenv.mkDerivation rec {
-  name = "intel-vaapi-driver-${version}";
-  inherit (libva) version;
-
-  src = fetchFromGitHub {
-    owner  = "01org";
-    repo   = "libva-intel-driver";
-    rev    = version;
-    sha256 = "1832nnva3d33wv52bj59bv62q7a807sdxjqqq0my7l9x7a4qdkzz";
+let
+  generic = sha256: vaLib: stdenv.mkDerivation rec {
+    name = "intel-vaapi-driver-${version}";
+    inherit (vaLib) version;
+
+    src = fetchFromGitHub {
+      owner  = "01org";
+      repo   = "libva-intel-driver";
+      rev    = version;
+      inherit sha256;
+    };
+
+    patchPhase = ''
+      patchShebangs ./src/shaders/gpp.py
+    '';
+
+    preConfigure = ''
+      sed -i -e "s,LIBVA_DRIVERS_PATH=.*,LIBVA_DRIVERS_PATH=$out/lib/dri," configure
+    '';
+
+    configureFlags = [
+      "--enable-drm"
+      "--enable-x11"
+      "--enable-wayland"
+    ];
+
+    nativeBuildInputs = [ autoreconfHook gnum4 pkgconfig python2 ];
+
+    buildInputs = [ vaLib intel-gpu-tools libdrm libX11 libXext mesa_noglu wayland ];
+
+    enableParallelBuilding = true;
+
+    meta = with stdenv.lib; {
+      description = "Intel driver for the VAAPI library";
+      homepage = http://cgit.freedesktop.org/vaapi/intel-driver/;
+      license = licenses.mit;
+      maintainers = with maintainers; [ garbas ];
+      platforms = platforms.unix;
+    };
   };
 
-  patchPhase = ''
-    patchShebangs ./src/shaders/gpp.py
-  '';
-
-  preConfigure = ''
-    sed -i -e "s,LIBVA_DRIVERS_PATH=.*,LIBVA_DRIVERS_PATH=$out/lib/dri," configure
-  '';
-
-  configureFlags = [
-    "--enable-drm"
-    "--enable-x11"
-    "--enable-wayland"
-  ];
-
-  nativeBuildInputs = [ autoreconfHook gnum4 pkgconfig python2 ];
-
-  buildInputs = [ intel-gpu-tools libdrm libva libX11 libXext mesa_noglu wayland ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    homepage = http://cgit.freedesktop.org/vaapi/intel-driver/;
-    license = licenses.mit;
-    description = "Intel driver for the VAAPI library";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ garbas ];
-  };
+in {
+  vaapiIntel_1 = generic "0bcdcjzas3090m3nb0by8x26p30mdqfdh0g57yzxbsk22j75v8qp" libva-full_1;
+  vaapiIntel_2 = generic "1832nnva3d33wv52bj59bv62q7a807sdxjqqq0my7l9x7a4qdkzz" libva-full_2;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2c1361d608e..b44d08bc5230 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9833,9 +9833,19 @@ with pkgs;
     withUtils = false;
   });
 
-  libva = callPackage ../development/libraries/libva { };
-  libva-full = libva.override { minimal = false; };
-  libva-utils = callPackage ../development/libraries/libva-utils { };
+  inherit (callPackage ../development/libraries/libva { })
+    libva_1
+    libva-full_1
+    libva_2
+    libva-full_2;
+
+  inherit (callPackage ../development/libraries/libva-utils { })
+    libva-utils_1
+    libva-utils_2;
+
+  libva = libva_2;
+  libva-full = libva-full_2;
+  libva-utils = libva-utils_2;
 
   libvdpau = callPackage ../development/libraries/libvdpau { };
 
@@ -11088,9 +11098,10 @@ with pkgs;
 
   v8_static = lowPrio (self.v8.override { static = true; });
 
-  vaapiIntel = callPackage ../development/libraries/vaapi-intel {
-    libva = libva-full; # also wants libva-{x11,drm,wayland}
-  };
+  inherit (callPackage ../development/libraries/vaapi-intel { })
+    vaapiIntel_1
+    vaapiIntel_2;
+  vaapiIntel = vaapiIntel_2;
 
   vaapiVdpau = callPackage ../development/libraries/vaapi-vdpau {
     libva = libva-full; # needs libva-{x11,glx}

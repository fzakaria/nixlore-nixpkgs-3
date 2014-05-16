From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] build primus for both 32 and 64 and a primusrun that references both
Date: Fri, 16 May 2014 07:46:32 +0000
Message-ID: <2669.patch.bb54fadd2547@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/bb54fadd254741215bafdfcf41494c8b0fd64771
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/primus/builder.sh  |  8 ++++----
 pkgs/tools/X11/primus/default.nix | 28 +++++++++++++++-------------
 pkgs/tools/X11/primus/lib.nix     | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  7 +++++++
 4 files changed, 46 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/tools/X11/primus/lib.nix

diff --git a/pkgs/tools/X11/primus/builder.sh b/pkgs/tools/X11/primus/builder.sh
index 6e0bb7d870a7..1f7d5186bfe6 100644
--- a/pkgs/tools/X11/primus/builder.sh
+++ b/pkgs/tools/X11/primus/builder.sh
@@ -3,10 +3,10 @@ source $stdenv/setup
 cp -r $src src
 cd src
 
-export LIBDIR=$out/x86_64
+export LIBDIR=$out/lib
 export PRIMUS_libGLa=$nvidia/lib/libGL.so
-export PRIMUS_libGLd=/var/run/opengl-driver/lib/libGL.so
-export PRIMUS_LOAD_GLOBAL=/var/run/opengl-driver/lib/libglapi.so
+export PRIMUS_libGLd=$mesa/lib/libGL.so
+export PRIMUS_LOAD_GLOBAL=$mesa/lib/libglapi.so
 
 make
-ln -s $out/x86_64/libGL.so.1 $out/x86_64/libGL.so
+ln -s $out/libGL.so.1 $out/libGL.so
diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
index 2adcb26b1c42..fe880cab8342 100644
--- a/pkgs/tools/X11/primus/default.nix
+++ b/pkgs/tools/X11/primus/default.nix
@@ -1,20 +1,22 @@
-{ stdenv, fetchgit
-, x11, mesa
-, linuxPackages
+{ stdenv
+, primusLib_x64
+, primusLib_i686
+, writeScript
 }:
 let
   version = "1.0.0";
+  primusrun = writeScript "primusrun"
+''
+  export LD_LIBRARY_PATH=${primusLib_x64}/lib:${primusLib_i686}/lib
+  exec "$@"
+'';
 in
 stdenv.mkDerivation {
   name = "primus-${version}";
-  src = fetchgit {
-    url = git://github.com/amonakov/primus.git;
-    rev = "074817614c014e3a99259388cb18fd54648b659a";
-    sha256 = "0mrh432md6zrm16avxyk57mgszrqpgwdjahspchvlaccqxp3x82v";
-  };
-
-  nvidia = linuxPackages.nvidia_x11;
-
-  buildInputs = [ x11 mesa ];
-  builder = ./builder.sh;
+  builder = writeScript "builder"
+  ''
+  source $stdenv/setup
+  mkdir -p $out/bin
+  cp ${primusrun} $out/bin/primusrun
+  '';
 }
diff --git a/pkgs/tools/X11/primus/lib.nix b/pkgs/tools/X11/primus/lib.nix
new file mode 100644
index 000000000000..c4c6474f9600
--- /dev/null
+++ b/pkgs/tools/X11/primus/lib.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchgit
+, x11, mesa
+, nvidia
+}:
+let
+  version = "1.0.0";
+in
+stdenv.mkDerivation {
+  name = "primus-lib-${version}";
+  src = fetchgit {
+    url = git://github.com/amonakov/primus.git;
+    rev = "074817614c014e3a99259388cb18fd54648b659a";
+    sha256 = "0mrh432md6zrm16avxyk57mgszrqpgwdjahspchvlaccqxp3x82v";
+  };
+
+  inherit nvidia mesa;
+
+  buildInputs = [ x11 mesa ];
+  builder = ./builder.sh;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ab439d4feb1..39e5243391d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9523,6 +9523,13 @@ let
   virtualgl = callPackage ../tools/X11/virtualgl { };
 
   primus = callPackage ../tools/X11/primus {
+    inherit writeScript;
+    primusLib_x64 = callPackage ../tools/X11/primus/lib.nix {
+      nvidia = linuxPackages.nvidia_x11;
+    };
+    primusLib_i686 = callPackage_i686 ../tools/X11/primus/lib.nix {
+      nvidia = callPackage_i686 ../os-specific/linux/nvidia-x11 { libsOnly = true; };
+    };
   };
 
   bumblebee = callPackage ../tools/X11/bumblebee {

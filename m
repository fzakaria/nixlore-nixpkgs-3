From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] seamless support for 64bit+32bit for primus
Date: Fri, 16 May 2014 07:46:33 +0000
Message-ID: <2669.patch.584eb6b69114@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/584eb6b691147b723684d2ba79eb36170ead84c6
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/primus/builder.sh  |  2 +-
 pkgs/tools/X11/primus/default.nix | 16 ++++++++++++----
 pkgs/top-level/all-packages.nix   | 12 +++++++-----
 3 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/X11/primus/builder.sh b/pkgs/tools/X11/primus/builder.sh
index 1f7d5186bfe6..3c6b6afdc09f 100644
--- a/pkgs/tools/X11/primus/builder.sh
+++ b/pkgs/tools/X11/primus/builder.sh
@@ -9,4 +9,4 @@ export PRIMUS_libGLd=$mesa/lib/libGL.so
 export PRIMUS_LOAD_GLOBAL=$mesa/lib/libglapi.so
 
 make
-ln -s $out/libGL.so.1 $out/libGL.so
+ln -s $LIBDIR/libGL.so.1 $LIBDIR/libGL.so
diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
index fe880cab8342..ca2f45a16a92 100644
--- a/pkgs/tools/X11/primus/default.nix
+++ b/pkgs/tools/X11/primus/default.nix
@@ -1,13 +1,15 @@
 { stdenv
-, primusLib_x64
-, primusLib_i686
+, primusLib
 , writeScript
+, primusLib_i686 ? null
 }:
+with stdenv.lib;
 let
-  version = "1.0.0";
+  version = "1.074817614c";
+  ld_path = makeLibraryPath ([primusLib] ++ optional (primusLib_i686 != null) primusLib_i686);
   primusrun = writeScript "primusrun"
 ''
-  export LD_LIBRARY_PATH=${primusLib_x64}/lib:${primusLib_i686}/lib
+  export LD_LIBRARY_PATH=${ld_path}
   exec "$@"
 '';
 in
@@ -19,4 +21,10 @@ stdenv.mkDerivation {
   mkdir -p $out/bin
   cp ${primusrun} $out/bin/primusrun
   '';
+
+  meta = {
+    homepage = https://github.com/amonakov/primus;
+    description = "Faster OpenGL offloading for Bumblebee";
+    maintainer = maintainers.coconnor;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39e5243391d9..1657e9119a08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9523,13 +9523,15 @@ let
   virtualgl = callPackage ../tools/X11/virtualgl { };
 
   primus = callPackage ../tools/X11/primus {
-    inherit writeScript;
-    primusLib_x64 = callPackage ../tools/X11/primus/lib.nix {
+    primusLib = callPackage ../tools/X11/primus/lib.nix {
       nvidia = linuxPackages.nvidia_x11;
     };
-    primusLib_i686 = callPackage_i686 ../tools/X11/primus/lib.nix {
-      nvidia = callPackage_i686 ../os-specific/linux/nvidia-x11 { libsOnly = true; };
-    };
+
+    primusLib_i686 = if system == "x86_64-linux"
+      then callPackage_i686 ../tools/X11/primus/lib.nix {
+             nvidia = callPackage_i686 ../os-specific/linux/nvidia-x11 { libsOnly = true; };
+           }
+      else null;
   };
 
   bumblebee = callPackage ../tools/X11/bumblebee {

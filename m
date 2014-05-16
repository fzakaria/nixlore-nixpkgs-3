From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] initial primus support
Date: Fri, 16 May 2014 07:46:31 +0000
Message-ID: <2669.patch.9ab5dc2cf42a@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/9ab5dc2cf42a8c5fda12a62ac7efbf3c819b135c
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicts:
	pkgs/top-level/all-packages.nix
---
 pkgs/tools/X11/primus/builder.sh  | 12 ++++++++++++
 pkgs/tools/X11/primus/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix   | 10 +++++++++-
 3 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/X11/primus/builder.sh
 create mode 100644 pkgs/tools/X11/primus/default.nix

diff --git a/pkgs/tools/X11/primus/builder.sh b/pkgs/tools/X11/primus/builder.sh
new file mode 100644
index 000000000000..6e0bb7d870a7
--- /dev/null
+++ b/pkgs/tools/X11/primus/builder.sh
@@ -0,0 +1,12 @@
+source $stdenv/setup
+
+cp -r $src src
+cd src
+
+export LIBDIR=$out/x86_64
+export PRIMUS_libGLa=$nvidia/lib/libGL.so
+export PRIMUS_libGLd=/var/run/opengl-driver/lib/libGL.so
+export PRIMUS_LOAD_GLOBAL=/var/run/opengl-driver/lib/libglapi.so
+
+make
+ln -s $out/x86_64/libGL.so.1 $out/x86_64/libGL.so
diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
new file mode 100644
index 000000000000..2adcb26b1c42
--- /dev/null
+++ b/pkgs/tools/X11/primus/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchgit
+, x11, mesa
+, linuxPackages
+}:
+let
+  version = "1.0.0";
+in
+stdenv.mkDerivation {
+  name = "primus-${version}";
+  src = fetchgit {
+    url = git://github.com/amonakov/primus.git;
+    rev = "074817614c014e3a99259388cb18fd54648b659a";
+    sha256 = "0mrh432md6zrm16avxyk57mgszrqpgwdjahspchvlaccqxp3x82v";
+  };
+
+  nvidia = linuxPackages.nvidia_x11;
+
+  buildInputs = [ x11 mesa ];
+  builder = ./builder.sh;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09c14b89a2a2..9ab439d4feb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9522,7 +9522,15 @@ let
 
   virtualgl = callPackage ../tools/X11/virtualgl { };
 
-  bumblebee = callPackage ../tools/X11/bumblebee { };
+  primus = callPackage ../tools/X11/primus {
+  };
+
+  bumblebee = callPackage ../tools/X11/bumblebee {
+    nvidia_x11_x64 = linuxPackages.nvidia_x11;
+    nvidia_x11_i686 = callPackage_i686 ../os-specific/linux/nvidia-x11 { libsOnly = true; };
+    virtualgl_x64 = virtualgl;
+    virtualgl_i686 = pkgsi686Linux.virtualgl;
+  };
 
   vkeybd = callPackage ../applications/audio/vkeybd {
     inherit (xlibs) libX11;

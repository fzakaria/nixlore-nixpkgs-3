From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add package xbrightness
Date: Fri, 16 Jan 2015 06:11:27 +0000
Message-ID: <5801.patch.ce8651ba1eef@nixpkgs.nixlore.dev>
In-Reply-To: <5801@nixpkgs.nixlore.dev>
References: <5801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5801/commits/ce8651ba1eef716d14a7867317712ec5eade231a
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xbrightness allows controlling by software the screen gamma and
brigthness settings for individual color channels.
---
 pkgs/tools/X11/xbrightness/builder.sh  | 16 +++++++++++++++
 pkgs/tools/X11/xbrightness/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/X11/xbrightness/builder.sh
 create mode 100644 pkgs/tools/X11/xbrightness/default.nix

diff --git a/pkgs/tools/X11/xbrightness/builder.sh b/pkgs/tools/X11/xbrightness/builder.sh
new file mode 100644
index 000000000000..f40ea0029912
--- /dev/null
+++ b/pkgs/tools/X11/xbrightness/builder.sh
@@ -0,0 +1,16 @@
+source $stdenv/setup
+
+configurePhase() {
+    xmkmf
+}
+
+buildPhase() {
+    make $makeFlags
+}
+
+installPhase() {
+    make install BINDIR=$out/bin
+    make install.man MANPATH=$out/share/man
+}
+
+genericBuild
diff --git a/pkgs/tools/X11/xbrightness/default.nix b/pkgs/tools/X11/xbrightness/default.nix
new file mode 100644
index 000000000000..9701a759656a
--- /dev/null
+++ b/pkgs/tools/X11/xbrightness/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, x11, xlibs }:
+
+stdenv.mkDerivation {
+
+  name = "xbrightness-0.3-mika-akk";
+  builder = ./builder.sh;
+  src = fetchurl {
+    url = http://shallowsky.com/software/xbrightness/xbrightness-0.3-mika-akk.tar.gz;
+    sha256 = "2564dbd393544657cdabe4cbf535d9cfb9abe8edddb1b8cdb1ed4d12f358626e";
+  };
+
+  buildInputs = [
+    xlibs.imake
+    xlibs.libX11
+    xlibs.libXaw
+    xlibs.libXext
+    xlibs.libXmu
+    xlibs.libXpm
+    xlibs.libXxf86vm
+  ];
+
+  meta = {
+    description = "X11 brigthness and gamma software control";
+    homepage = http://shallowsky.com/software;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6588aea9c0c..f5a43e456a3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2808,6 +2808,8 @@ let
 
   xarchiver = callPackage ../tools/archivers/xarchiver { };
 
+  xbrightness = callPackage ../tools/X11/xbrightness { };
+
   xcruiser = callPackage ../applications/misc/xcruiser { };
 
   unarj = callPackage ../tools/archivers/unarj { };

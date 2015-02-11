From: "dasuxullebt" <dasuxullebt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added nxproxy, libXcomp and x2goclient
Date: Wed, 11 Feb 2015 11:57:35 +0000
Message-ID: <6301.patch.e76d831aad7d@nixpkgs.nixlore.dev>
In-Reply-To: <6301@nixpkgs.nixlore.dev>
References: <6301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6301/commits/e76d831aad7d678532e53b3851fbd7d8a2645423
X-GitHub-Login: dasuxullebt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/x2goclient/default.nix  | 31 +++++++++++++++++
 .../libraries/libxcomp/default.nix            | 34 +++++++++++++++++++
 pkgs/tools/admin/nxproxy/default.nix          | 26 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++
 4 files changed, 97 insertions(+)
 create mode 100644 pkgs/applications/networking/remote/x2goclient/default.nix
 create mode 100644 pkgs/development/libraries/libxcomp/default.nix
 create mode 100644 pkgs/tools/admin/nxproxy/default.nix

diff --git a/pkgs/applications/networking/remote/x2goclient/default.nix b/pkgs/applications/networking/remote/x2goclient/default.nix
new file mode 100644
index 000000000000..6dddf530cef6
--- /dev/null
+++ b/pkgs/applications/networking/remote/x2goclient/default.nix
@@ -0,0 +1,31 @@
+{ fetchurl, stdenv, nxproxy, qt4, openldap, libssh, libXpm, cups, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  version = "4.0.3.1";
+  name = "x2goclient-${version}";
+
+  src = fetchurl {
+    url = "http://code.x2go.org/releases/source/x2goclient/x2goclient-4.0.3.1.tar.gz";
+    md5 = "ef9a20ef96f7c31cc20ece9ebbf1e007";
+  };
+
+
+  buildInputs = [ nxproxy qt4 openldap libssh libXpm cups makeWrapper ];
+
+  preBuild = ''
+    lrelease x2goclient.pro;
+    qmake;
+  '';
+  postInstall = ''
+    mkdir -p $out/bin;
+    cp x2goclient $out/bin;
+    cp -a man $out;
+    wrapProgram "$out/bin/x2goclient" --suffix PATH : "${nxproxy}/bin";
+  '';
+  meta = {
+    homepage = "http://x2go.org/";
+    license = stdenv.lib.licenses.gpl2;
+    description = "A graphical remote desktop client utilizing NoMachine's NX3 technology";
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libxcomp/default.nix b/pkgs/development/libraries/libxcomp/default.nix
new file mode 100644
index 000000000000..2ffb72968fee
--- /dev/null
+++ b/pkgs/development/libraries/libxcomp/default.nix
@@ -0,0 +1,34 @@
+{ fetchgit, stdenv, libX11, autoconf, zlib, libjpeg, libpng12 }:
+
+stdenv.mkDerivation rec {
+  name = "libxcomp";
+  version = "3.5.0";
+
+  src = fetchgit {
+    url = "git://code.x2go.org/nx-libs.git";
+    rev = "48e2c84f3396de62caa520a7385d3ae890216d7b";
+    sha256 = "1df8cwn5nny44qcy6ip8rlibhd02v9813aqfpfdhiy0blb10r6ql";
+  };
+
+
+  buildInputs = [ libX11 autoconf zlib libjpeg libpng12 ];
+
+  preConfigure = ''
+    cd nxcomp/;
+    autoconf;
+  '';
+
+  postInstall = ''
+    mkdir $out/lib
+    cp libXcomp.so libXcomp.so.3 libXcomp.so.3.5.0 $out/lib
+    mkdir $out/include
+    cp NX.h $out/include
+	    '';
+
+  meta = {
+    homepage = "http://code.x2go.org/gitweb?p=nx-libs.git;a=summary";
+    license = stdenv.lib.licenses.gpl2;
+    description = "NX compression library";
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/tools/admin/nxproxy/default.nix b/pkgs/tools/admin/nxproxy/default.nix
new file mode 100644
index 000000000000..f22e27e0fa83
--- /dev/null
+++ b/pkgs/tools/admin/nxproxy/default.nix
@@ -0,0 +1,26 @@
+{ fetchgit, stdenv, libxcomp, autoconf }:
+
+stdenv.mkDerivation rec {
+  name = "nxproxy";
+  version = "3.5.0";
+
+  src = fetchgit {
+    url = "git://code.x2go.org/nx-libs.git";
+    rev = "48e2c84f3396de62caa520a7385d3ae890216d7b";
+    sha256 = "1df8cwn5nny44qcy6ip8rlibhd02v9813aqfpfdhiy0blb10r6ql";
+  };
+
+
+  buildInputs = [ libxcomp autoconf ];
+
+  preConfigure = ''
+    cd nxproxy/;
+    autoconf;
+  '';
+  meta = {
+    homepage = "http://code.x2go.org/gitweb?p=nx-libs.git;a=summary";
+    license = stdenv.lib.licenses.gpl2;
+    description = "NX compression proxy";
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be44fa2d5adf..d944e13ecc8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1753,6 +1753,8 @@ let
 
   libibverbs = callPackage ../development/libraries/libibverbs { };
 
+  libxcomp = callPackage ../development/libraries/libxcomp { };
+
   librdmacm = callPackage ../development/libraries/librdmacm { };
 
   logcheck = callPackage ../tools/system/logcheck {
@@ -2051,6 +2053,10 @@ let
 
   nylon = callPackage ../tools/networking/nylon { };
 
+  nxproxy = callPackage ../tools/admin/nxproxy { };
+
+  x2goclient = callPackage ../applications/networking/remote/x2goclient { };
+
   nzbget = callPackage ../tools/networking/nzbget { };
 
   oathToolkit = callPackage ../tools/security/oath-toolkit { };

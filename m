From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] tclgpg: New package, pre-1.0 release.
Date: Sun, 09 Sep 2012 05:39:17 +0000
Message-ID: <127.patch.882289a583c1@nixpkgs.nixlore.dev>
In-Reply-To: <127@nixpkgs.nixlore.dev>
References: <127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127/commits/882289a583c11ec38d64d4509431e81a42b95177
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library has not been released so far, but it is used by Tkabber and some
other software in Tcl (none of them is in nixpkgs so far).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/tclgpg/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/tclgpg/default.nix

diff --git a/pkgs/development/libraries/tclgpg/default.nix b/pkgs/development/libraries/tclgpg/default.nix
new file mode 100644
index 000000000000..d8bea7f14e3e
--- /dev/null
+++ b/pkgs/development/libraries/tclgpg/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchsvn, autoconf, automake, tcl, tcllib, gnupg }:
+
+stdenv.mkDerivation rec {
+  name = "tclgpg-${version}";
+  version = "1.0pre";
+
+  src = fetchsvn {
+    url = "http://tclgpg.googlecode.com/svn/trunk";
+    rev = 74;
+    sha256 = "5207b1d246fea6d4527e8c044579dae45a2e31eeaa5633f4f97c7e7b54ec27c5";
+  };
+
+  configureFlags = "--with-tcl=" + tcl + "/lib "
+                 + "--with-tclinclude=" + tcl + "/include ";
+
+  preConfigure = ''
+    configureFlags="--exec_prefix=$prefix $configureFlags"
+    sed -i -e 's|dtplite|TCLLIBPATH="${tcllib}/lib/tcllib${tcllib.version}" &|' Makefile.in
+    autoreconf -vfi
+  '';
+
+  prePatch = ''
+    sed -i -e 's|\[auto_execok gpg\]|"${gnupg}/bin/gpg2"|' tclgpg.tcl
+  '';
+
+  passthru = {
+    libPrefix = "gpg1.0";
+  };
+
+  buildInputs = [ autoconf automake tcl tcllib ];
+
+  meta = {
+    homepage = http://code.google.com/p/tclgpg/;
+    description = "A Tcl interface to GNU Privacy Guard";
+    license = stdenv.lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c6f65ff841f..4201d879ac85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4867,6 +4867,8 @@ let
 
   tclap = callPackage ../development/libraries/tclap {};
 
+  tclgpg = callPackage ../development/libraries/tclgpg { };
+
   tcllib = callPackage ../development/libraries/tcllib { };
 
   tcltls = callPackage ../development/libraries/tcltls { };

From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Sublime3: Refactor as a fuction to avoid duplicating parameters
Date: Tue, 03 Apr 2018 12:05:42 +0000
Message-ID: <38383.patch.2752aadde26d@nixpkgs.nixlore.dev>
In-Reply-To: <38383@nixpkgs.nixlore.dev>
References: <38383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38383/commits/2752aadde26db3b92a096958b5e2ce8ecd776b8c
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/3/common.nix | 16 +++++++++-------
 .../editors/sublime/3/dev/default.nix          | 11 -----------
 .../editors/sublime/3/packages.nix             | 18 ++++++++++++++++++
 .../editors/sublime/3/stable/default.nix       | 11 -----------
 pkgs/top-level/all-packages.nix                |  6 +++---
 5 files changed, 30 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/applications/editors/sublime/3/dev/default.nix
 create mode 100644 pkgs/applications/editors/sublime/3/packages.nix
 delete mode 100644 pkgs/applications/editors/sublime/3/stable/default.nix

diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 2a9e7e7628a5..7185a82a9601 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -1,6 +1,8 @@
+{buildVersion, x32sha256, x64sha256}:
+
 { fetchurl, stdenv, glib, xorg, cairo, gtk2, pango, makeWrapper, openssl, bzip2,
   pkexecPath ? "/run/wrappers/bin/pkexec", libredirect,
-  gksuSupport ? false, gksu, unzip, zip, bash, build, x32sha256, x64sha256 }:
+  gksuSupport ? false, gksu, unzip, zip, bash}:
 
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 assert gksuSupport -> gksu != null;
@@ -25,11 +27,11 @@ in let
 
   # package with just the binaries
   sublime = stdenv.mkDerivation {
-    name = "sublimetext3-${build}-bin";
+    name = "sublimetext3-${buildVersion}-bin";
     src =
       fetchurl {
-        name = "sublimetext-${build}.tar.bz2";
-        url = "https://download.sublimetext.com/sublime_text_3_build_${build}_${arch}.tar.bz2";
+        name = "sublimetext-${buildVersion}.tar.bz2";
+        url = "https://download.sublimetext.com/sublime_text_3_build_${buildVersion}_${arch}.tar.bz2";
         sha256 = archSha256;
       };
 
@@ -84,8 +86,8 @@ in let
       wrapProgram $out/plugin_host --prefix LD_PRELOAD : ${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}/libgcc_s.so.1:${openssl.out}/lib/libssl.so:${bzip2.out}/lib/libbz2.so
     '';
   };
-in stdenv.mkDerivation {
-  name = "sublimetext3-${build}";
+in stdenv.mkDerivation (rec {
+  name = "sublimetext3-${buildVersion}";
 
   phases = [ "installPhase" ];
 
@@ -114,4 +116,4 @@ in stdenv.mkDerivation {
     license = licenses.unfree;
     platforms = platforms.linux;
   };
-}
+})
diff --git a/pkgs/applications/editors/sublime/3/dev/default.nix b/pkgs/applications/editors/sublime/3/dev/default.nix
deleted file mode 100644
index 768f8f8f7ee6..000000000000
--- a/pkgs/applications/editors/sublime/3/dev/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ fetchurl, stdenv, glib, xorg, cairo, gtk2, pango, makeWrapper, openssl, bzip2,
-  pkexecPath ? "/run/wrappers/bin/pkexec", libredirect,
-  gksuSupport ? false, gksu, unzip, zip, bash }:
-
-import ../common.nix {
-  inherit fetchurl stdenv glib xorg cairo gtk2 pango makeWrapper openssl bzip2 pkexecPath libredirect gksuSupport gksu unzip zip bash;
-
-  build = "3160";
-  x32sha256 = "0vib7d6g47pxkr41isarig985l2msgal6ad9b9qx497aa8v031r5";
-  x64sha256 = "0dy2w3crb1079w1n3pj37hy4qklvblrl742nrd3n4c7rzmzsg71b";
-}
diff --git a/pkgs/applications/editors/sublime/3/packages.nix b/pkgs/applications/editors/sublime/3/packages.nix
new file mode 100644
index 000000000000..a3a3dfb14667
--- /dev/null
+++ b/pkgs/applications/editors/sublime/3/packages.nix
@@ -0,0 +1,18 @@
+{ callPackage }:
+
+let
+  common = opts: callPackage (import ./common.nix opts);
+in
+  rec {
+    sublime3-dev = common rec {
+      buildVersion = "3160";
+      x32sha256 = "0vib7d6g47pxkr41isarig985l2msgal6ad9b9qx497aa8v031r5";
+      x64sha256 = "0dy2w3crb1079w1n3pj37hy4qklvblrl742nrd3n4c7rzmzsg71b";
+    } {};
+
+    sublime3 = common rec {
+      buildVersion = "3143";
+      x32sha256 = "0dgpx4wij2m77f478p746qadavab172166bghxmj7fb61nvw9v5i";
+      x64sha256 = "06b554d2cvpxc976rvh89ix3kqc7klnngvk070xrs8wbyb221qcw";    
+    } {};
+  }
diff --git a/pkgs/applications/editors/sublime/3/stable/default.nix b/pkgs/applications/editors/sublime/3/stable/default.nix
deleted file mode 100644
index 031c5ba7f669..000000000000
--- a/pkgs/applications/editors/sublime/3/stable/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ fetchurl, stdenv, glib, xorg, cairo, gtk2, pango, makeWrapper, openssl, bzip2,
-  pkexecPath ? "/run/wrappers/bin/pkexec", libredirect,
-  gksuSupport ? false, gksu, unzip, zip, bash }:
-
-import ../common.nix {
-  inherit fetchurl stdenv glib xorg cairo gtk2 pango makeWrapper openssl bzip2 pkexecPath libredirect gksuSupport gksu unzip zip bash;
-
-  build = "3143";
-  x32sha256 = "0dgpx4wij2m77f478p746qadavab172166bghxmj7fb61nvw9v5i";
-  x64sha256 = "06b554d2cvpxc976rvh89ix3kqc7klnngvk070xrs8wbyb221qcw";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47ca6be530dc..d225e318258c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17802,11 +17802,11 @@ with pkgs;
     inherit sbcl lispPackages;
   };
 
-  sublime = callPackage ../applications/editors/sublime/2 { };
+  sublime3Packages = recurseIntoAttrs (callPackage ../applications/editors/sublime/3/packages.nix { });
 
-  sublime3 = lowPrio (callPackage ../applications/editors/sublime/3/stable { });
+  sublime3 = sublime3Packages.sublime3;
 
-  sublime3-dev = lowPrio (callPackage ../applications/editors/sublime/3/dev { });
+  sublime3-dev = sublime3Packages.sublime3-dev;
 
   inherit (callPackages ../applications/version-management/subversion/default.nix {
       bdbSupport = true;

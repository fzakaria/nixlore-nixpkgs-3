From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3cmd: 1.0.1 -> 1.5.2 and remove git version
Date: Thu, 02 Apr 2015 16:58:30 +0000
Message-ID: <7138.patch.6b47ddf99916@nixpkgs.nixlore.dev>
In-Reply-To: <7138@nixpkgs.nixlore.dev>
References: <7138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7138/commits/6b47ddf9991698b7cfc427e508ffa7058123e3bb
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/s3cmd/default.nix | 19 ++++++++-----------
 pkgs/tools/networking/s3cmd/git.nix     | 19 -------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 8 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/tools/networking/s3cmd/git.nix

diff --git a/pkgs/tools/networking/s3cmd/default.nix b/pkgs/tools/networking/s3cmd/default.nix
index 83a8b4cafef0..2287671aef2e 100644
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ b/pkgs/tools/networking/s3cmd/default.nix
@@ -1,23 +1,20 @@
 { stdenv, fetchurl, pythonPackages }:
 
-stdenv.mkDerivation rec {
-  name = "s3cmd-1.0.1";
+pythonPackages.buildPythonPackage rec {
+  name = "s3cmd-1.5.2";
   
   src = fetchurl {
     url = "mirror://sourceforge/s3tools/${name}.tar.gz";
-    sha256 = "1kmxhilwix5plv3qb49as6jknll3pq5abw948h28jisskkm2cs6p";
+    sha256 = "0bdl2wvh4nri4n6hpaa8s9lk98xy4a1b0l9ym54fvmxxx1j6g2pz";
   };
 
-  buildInputs = [ pythonPackages.python pythonPackages.wrapPython ];
+  propagatedBuildInputs = with pythonPackages; [ python_magic dateutil ];
 
-  installPhase =
-    ''
-      python setup.py install --prefix=$out
-      wrapPythonPrograms
-    '';
-
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://s3tools.org/;
     description = "A command-line tool to manipulate Amazon S3 buckets";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.spwhitt ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/tools/networking/s3cmd/git.nix b/pkgs/tools/networking/s3cmd/git.nix
deleted file mode 100644
index 6193137c8d41..000000000000
--- a/pkgs/tools/networking/s3cmd/git.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchgit, pythonPackages }:
-
-pythonPackages.buildPythonPackage rec {
-  name = "s3cmd-1.5-pre-81e3842f7a";
-
-  src  = fetchgit {
-    url    = "https://github.com/s3tools/s3cmd.git";
-    rev    = "81e3842f7afbc8c629f408f4d7dc22058f7bd536";
-    sha256 = "13jqw19ws5my8r856j1p7xydwpyp8agnzxkjv6pa7h72wl7rz90i";
-  };
-
-  propagatedBuildInputs = with pythonPackages; [ dateutil ];
-
-  meta = with stdenv.lib;  {
-    description = "Command line tool for managing Amazon S3 and CloudFront services";
-    homepage    = http://s3tools.org/s3cmd;
-    license     = licenses.gpl2;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57eba0ebcd56..c43ee4705df3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2611,8 +2611,6 @@ let
 
   s3cmd = callPackage ../tools/networking/s3cmd { };
 
-  s3cmd_15_pre_81e3842f7a = lowPrio (callPackage ../tools/networking/s3cmd/git.nix { });
-
   s3sync = callPackage ../tools/networking/s3sync {
     ruby = ruby_1_8;
   };

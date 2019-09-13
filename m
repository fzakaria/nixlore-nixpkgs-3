From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpart0: fix build
Date: Fri, 13 Sep 2019 17:59:33 +0000
Message-ID: <68695.patch.d6b6610328a9@nixpkgs.nixlore.dev>
In-Reply-To: <68695@nixpkgs.nixlore.dev>
References: <68695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68695/commits/d6b6610328a9c3609612959f365df98705e0725c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/nixpart/0.4/default.nix |  9 +++---
 .../filesystems/nixpart/0.4/pykickstart.nix   | 31 -------------------
 2 files changed, 5 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/nixpart/0.4/pykickstart.nix

diff --git a/pkgs/tools/filesystems/nixpart/0.4/default.nix b/pkgs/tools/filesystems/nixpart/0.4/default.nix
index 129283e83ebe..fea44dc5f03f 100644
--- a/pkgs/tools/filesystems/nixpart/0.4/default.nix
+++ b/pkgs/tools/filesystems/nixpart/0.4/default.nix
@@ -10,7 +10,8 @@
 let
   blivet = import ./blivet.nix {
     inherit stdenv fetchurl buildPythonApplication;
-    inherit pykickstart pyparted pyblock cryptsetup multipath_tools;
+    inherit pyparted pyblock cryptsetup multipath_tools;
+    inherit (python.pkgs) pykickstart;
     inherit useNixUdev;
     inherit (pkgs) lsof utillinux systemd;
     libselinux = pkgs.libselinux.override { enablePython = true; };
@@ -44,9 +45,9 @@ let
     inherit stdenv fetchurl python lvm2 dmraid;
   };
 
-  pykickstart = import ./pykickstart.nix {
-    inherit stdenv fetchurl python buildPythonApplication urlgrabber;
-  };
+  #pykickstart = import ./pykickstart.nix {
+  #  inherit stdenv fetchurl python buildPythonApplication urlgrabber;
+  #};
 
   pyparted = import ./pyparted.nix {
     inherit stdenv fetchurl python buildPythonApplication parted;
diff --git a/pkgs/tools/filesystems/nixpart/0.4/pykickstart.nix b/pkgs/tools/filesystems/nixpart/0.4/pykickstart.nix
deleted file mode 100644
index 8a1fce780378..000000000000
--- a/pkgs/tools/filesystems/nixpart/0.4/pykickstart.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, python, buildPythonApplication, fetchurl, urlgrabber }:
-
-buildPythonApplication rec {
-  pname = "pykickstart";
-  version = "1.99.39";
-  md5_path = "d249f60aa89b1b4facd63f776925116d";
-
-  src = fetchurl {
-    url = "https://src.fedoraproject.org/repo/pkgs/pykickstart/"
-        + "${pname}-${version}.tar.gz/${md5_path}/${pname}-${version}.tar.gz";
-    sha256 = "e0d0f98ac4c5607e6a48d5c1fba2d50cc804de1081043f9da68cbfc69cad957a";
-  };
-
-  postPatch = ''
-    sed -i -e "s/for tst in tstList/for tst in sorted(tstList, \
-               key=lambda m: m.__name__)/" tests/baseclass.py
-  '';
-
-  propagatedBuildInputs = [ urlgrabber ];
-
-  checkPhase = ''
-    export PYTHONPATH="$PYTHONPATH:."
-    ${python}/bin/${python.executable} tests/baseclass.py -vv
-  '';
-
-  meta = {
-    homepage = http://fedoraproject.org/wiki/Pykickstart;
-    description = "Read and write Fedora kickstart files";
-    license = stdenv.lib.licenses.gpl2Plus;
-  };
-}

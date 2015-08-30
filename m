From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap-ng: update to 0.7.7 and optionally build python library
Date: Sun, 30 Aug 2015 14:14:19 +0000
Message-ID: <9555.patch.ec94fd185ec7@nixpkgs.nixlore.dev>
In-Reply-To: <9555@nixpkgs.nixlore.dev>
References: <9555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9555/commits/ec94fd185ec7faf7cfcf161350a8b11cf3a557a6
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libcap-ng/default.nix | 21 ++++++++++++++++----
 pkgs/top-level/all-packages.nix              |  4 ++++
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/libcap-ng/default.nix b/pkgs/os-specific/linux/libcap-ng/default.nix
index 3670f06e5439..cbd92ef5e1c7 100644
--- a/pkgs/os-specific/linux/libcap-ng/default.nix
+++ b/pkgs/os-specific/linux/libcap-ng/default.nix
@@ -1,17 +1,30 @@
-{ stdenv, fetchurl, python }:
+{ stdenv, fetchurl, pkgs, python, linuxHeaders
+, pythonSupport ? false, swig, python3
+}:
 
 assert stdenv.isLinux;
 
 stdenv.mkDerivation rec {
   name = "libcap-ng-${version}";
-  version = "0.7.3";
+  version = "0.7.7";
 
   src = fetchurl {
     url = "${meta.homepage}/${name}.tar.gz";
-    sha256 = "1cavlcrpqi4imkmagjhw65br8rv2fsbhf68mm3lczr51sg44392w";
+    sha256 = "615549ce39b333f6b78baee0c0b4ef18bc726c6bf1cca123dfd89dd963f6d06b";
   };
 
-  buildInputs = [ python ]; # ToDo? optional swig for python bindings
+  preBuild = ''
+    for python in python python3; do
+      substituteInPlace "bindings/$python/Makefile" \
+        --replace "/usr/include/linux" "${pkgs.linuxHeaders}/include/linux"
+    done
+  '';
+
+  buildInputs = with pkgs; [ python linuxHeaders ]
+  # TODO: allow building only python2
+  ++ stdenv.lib.optional pythonSupport [ swig python3 ];
+
+  configureFlags = if pythonSupport then "--with-python=$(python3)/bin/python3" else "--without-python3";
 
   meta = {
     description = "Library for working with POSIX capabilities";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b138b84e6a0..94baf8dbf7a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10020,6 +10020,10 @@ let
 
   libcap_ng = callPackage ../os-specific/linux/libcap-ng { };
 
+  libcap_ng_python = callPackage ../os-specific/linux/libcap-ng {
+    pythonSupport = true;
+  };
+
   libnscd = callPackage ../os-specific/linux/libnscd { };
 
   libnotify = callPackage ../development/libraries/libnotify { };

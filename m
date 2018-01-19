From: "Dmitry Moskowski" <me@corpix.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apparmor: better way to depend on python
Date: Fri, 19 Jan 2018 15:48:32 +0000
Message-ID: <34049.patch.2d817d37ff38@nixpkgs.nixlore.dev>
In-Reply-To: <34049@nixpkgs.nixlore.dev>
References: <34049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34049/commits/2d817d37ff3830f7e930d5639b07c94feb7b6c09
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 4e8c9858ce3a..05de14b80d00 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -2,7 +2,7 @@
 , pkgconfig, which
 , flex, bison
 , linuxHeaders ? stdenv.cc.libc.linuxHeaders
-, python3Packages
+, python3
 , gawk
 , perl
 , swig
@@ -11,8 +11,6 @@
 }:
 
 let
-  python = python3Packages.python;
-
   apparmor-series = "2.12";
   apparmor-patchver = "0";
   apparmor-version = apparmor-series + "." + apparmor-patchver;
@@ -55,7 +53,7 @@ let
 
     buildInputs = [
       perl
-      python
+      python3
     ];
 
     # required to build apparmor-parser
@@ -86,7 +84,7 @@ let
 
     buildInputs = [
       perl
-      python
+      python3
       libapparmor
       libapparmor.python
     ];
@@ -98,7 +96,7 @@ let
 
     postInstall = ''
       for prog in aa-audit aa-autodep aa-cleanprof aa-complain aa-disable aa-enforce aa-genprof aa-logprof aa-mergeprof aa-status aa-unconfined ; do
-        wrapProgram $out/bin/$prog --prefix PYTHONPATH : "$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
+        wrapProgram $out/bin/$prog --prefix PYTHONPATH : "$out/lib/${python3.libPrefix}/site-packages:$PYTHONPATH"
       done
 
       for prog in aa-notify ; do

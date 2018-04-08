From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] pythonPackages.pycups: move expression
Date: Sun, 08 Apr 2018 01:04:33 +0000
Message-ID: <38586.patch.4f22a2108085@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/4f22a2108085c70b7636a62e5b13c2fc81d8d633
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 150d0b7428c2a92e70844df92c3b4a3b112d9b07)
---
 pkgs/development/python-modules/pycups/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                 | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycups/default.nix b/pkgs/development/python-modules/pycups/default.nix
index 28dff352e389..c9dce5597017 100644
--- a/pkgs/development/python-modules/pycups/default.nix
+++ b/pkgs/development/python-modules/pycups/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchurl, cups, libiconv }:
+{ lib, buildPythonPackage, fetchurl, cups }:
 
 buildPythonPackage rec {
   pname = "pycups";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "c381be011889ca6f728598578c89c8ac9f7ab1e95b614474df9f2fa831ae5335";
   };
 
-  buildInputs = [ cups ] ++ lib.optional stdenv.isDarwin libiconv;
+  buildInputs = [ cups ];
 
   # Wants to connect to CUPS
   doCheck = false;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39fd99701a48..fefd97599ef2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12534,6 +12534,15 @@ in {
 
   pycups = callPackage ../development/python-modules/pycups { };
 
+  pycurl = buildPythonPackage (rec {
+    name = "pycurl-7.19.5.1";
+    disabled = isPyPy; # https://github.com/pycurl/pycurl/issues/208
+
+    src = pkgs.fetchurl {
+      url = "http://pycurl.sourceforge.net/download/${name}.tar.gz";
+      sha256 = "0v5w66ir3siimfzg3kc8hfrrilwwnbxq5bvipmrpyxar0kw715vf";
+    };
+
   pycurl = callPackage ../development/python-modules/pycurl { };
 
   pycurl2 = buildPythonPackage (rec {

From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 01:30:18 +0000
Message-ID: <40417.patch.cc96d215cecd@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417/commits/cc96d215cecd9859845392289d0255f29402a62b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it was done before didn't even really work because it inherited
top-level `packageOverrides` into `python-packages.nix` and top-level
`packageOverrides` has a different type.

This patch copies the way Haskell and R do the same thing.
---
 pkgs/development/interpreters/python/cpython/2.7/default.nix | 4 +---
 pkgs/development/interpreters/python/cpython/3.4/default.nix | 4 +---
 pkgs/development/interpreters/python/cpython/3.5/default.nix | 4 +---
 pkgs/development/interpreters/python/cpython/3.6/default.nix | 4 +---
 pkgs/top-level/python-packages.nix                           | 5 +++--
 5 files changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 98e5b4b1da0e..0e3a85793866 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -18,8 +18,6 @@
 , python-setup-hook
 # Some proprietary libs assume UCS2 unicode, especially on darwin :(
 , ucsEncoding ? 4
-# For the Python package set
-, pkgs, packageOverrides ? (self: super: {})
 }:
 
 assert x11Support -> tcl != null
@@ -227,7 +225,7 @@ in stdenv.mkDerivation {
       '';
 
     passthru = let
-      pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+      pythonPackages = callPackage ../../../../../top-level/python-packages.nix { python=self; };
     in rec {
       inherit libPrefix sitePackages x11Support hasDistutilsCxxPatch ucsEncoding;
       executable = libPrefix;
diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
index 797a5be40ff3..5535313ee302 100644
--- a/pkgs/development/interpreters/python/cpython/3.4/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.4/default.nix
@@ -14,8 +14,6 @@
 , self
 , CF, configd
 , python-setup-hook
-# For the Python package set
-, pkgs, packageOverrides ? (self: super: {})
 }:
 
 assert x11Support -> tcl != null
@@ -161,7 +159,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../top-level/python-packages.nix { python=self; };
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 6dbf9a09cf56..0a14febfba4a 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -14,8 +14,6 @@
 , self
 , CF, configd
 , python-setup-hook
-# For the Python package set
-, pkgs, packageOverrides ? (self: super: {})
 }:
 
 assert x11Support -> tcl != null
@@ -155,7 +153,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../top-level/python-packages.nix { python=self; };
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index cc8f6228f623..b3938817bb42 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -15,8 +15,6 @@
 , self
 , CF, configd
 , python-setup-hook
-# For the Python package set
-, pkgs, packageOverrides ? (self: super: {})
 }:
 
 assert x11Support -> tcl != null
@@ -178,7 +176,7 @@ in stdenv.mkDerivation {
   '';
 
   passthru = let
-    pythonPackages = callPackage ../../../../../top-level/python-packages.nix {python=self; overrides=packageOverrides;};
+    pythonPackages = callPackage ../../../../../top-level/python-packages.nix { python=self; };
   in rec {
     inherit libPrefix sitePackages x11Support;
     executable = "${libPrefix}m";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9033c3d825d..158c8a595dee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6,10 +6,11 @@
 #
 # For more details, please see the Python section in the Nixpkgs manual.
 
-{ pkgs
+{ config
+, pkgs
 , stdenv
 , python
-, overrides ? (self: super: {})
+, overrides ? config.pythonPackageOverrides or (self: super: {})
 }:
 
 with pkgs.lib;

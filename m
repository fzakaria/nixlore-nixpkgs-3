From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages: make package set extensible
Date: Fri, 08 May 2020 20:44:07 +0000
Message-ID: <87299.patch.3973b0529935@nixpkgs.nixlore.dev>
In-Reply-To: <87299@nixpkgs.nixlore.dev>
References: <87299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87299/commits/3973b052993514a36bc63e7f6087cc391f71cfdd
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/perl/default.nix | 16 +++++++++----
 pkgs/development/perl-modules/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  9 +++----
 3 files changed, 41 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/perl-modules/default.nix

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 6b7d1d4d99cc..c3b9903a19c6 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -1,5 +1,13 @@
-{ config, lib, stdenv, fetchurl, pkgs, buildPackages, callPackage
-, enableThreading ? true, coreutils, makeWrapper
+{ buildPackages
+, callPackage
+, coreutils
+, enableThreading ? true
+, fetchurl
+, lib
+, makeWrapper
+, packageOverrides ? (self: super: { })
+, pkgs
+, stdenv
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -111,9 +119,9 @@ let
     passthru = rec {
       interpreter = "${perl}/bin/perl";
       libPrefix = "lib/perl5/site_perl";
-      pkgs = callPackage ../../../top-level/perl-packages.nix {
+      pkgs = callPackage ../../perl-modules {
         inherit perl buildPerl;
-        overrides = config.perlPackageOverrides or (p: {}); # TODO: (self: super: {}) like in python
+        overrides = packageOverrides;
       };
       buildEnv = callPackage ./wrapper.nix {
         inherit perl;
diff --git a/pkgs/development/perl-modules/default.nix b/pkgs/development/perl-modules/default.nix
new file mode 100644
index 000000000000..2824fbfd7bc1
--- /dev/null
+++ b/pkgs/development/perl-modules/default.nix
@@ -0,0 +1,24 @@
+# inspired by pkgs/development/lua-modules/default.nix
+{ buildPerl
+, callPackage
+, config
+, lib
+, overrides ? (self: super: { })
+, perl
+, pkgs
+}:
+
+with lib;
+let
+  initialPackages = (
+    callPackage ../../top-level/perl-packages.nix {
+      inherit perl pkgs buildPerl;
+    }
+  );
+  configOverrides = self: super:
+    (config.perlPackageOverrides or (pkgs: { })) pkgs;
+in
+makeExtensible
+  (extends overrides
+    (extends configOverrides
+      initialPackages))
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6440d01b45de..fe41720a09fd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8,16 +8,16 @@
 { config
 , stdenv, lib, buildPackages, pkgs
 , fetchurl, fetchgit, fetchpatch, fetchFromGitHub
-, perl, overrides, buildPerl, shortenPerlShebang
+, perl, buildPerl, shortenPerlShebang
 }:
 
 # cpan2nix assumes that perl-packages.nix will be used only with perl 5.30.3 or above
 assert lib.versionAtLeast perl.version "5.30.3";
 let
   inherit (lib) maintainers teams;
-  self = _self // (overrides pkgs);
-  _self = with self; {
+  packages = (self:
 
+with self; {
   inherit perl;
   perlPackages = self;
 
@@ -23601,4 +23601,5 @@ let
   SubExporterUtil = self.SubExporter;
   version = self.Version;
 
-}; in self
+});
+in packages

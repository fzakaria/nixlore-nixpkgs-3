From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] misc pkgs: Explicitly pass in PERL and other buildInputs
Date: Wed, 30 Aug 2017 22:07:55 +0000
Message-ID: <28769.patch.04df64cf4114@nixpkgs.nixlore.dev>
In-Reply-To: <28769@nixpkgs.nixlore.dev>
References: <28769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28769/commits/04df64cf4114955a657bfce0c672ac3cd3d8be7e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because buildInputs don't go on the PATH, this is needed for configure
scripts to find them. But it would be nice to try a cross build first to
see if these deps actually are only needed at run time, because if not,
adding additional build-time deps is a far lighter way to get configure
scripts to find them.
---
 pkgs/development/tools/misc/autoconf/2.13.nix            | 5 +++++
 pkgs/development/tools/misc/autoconf/2.64.nix            | 5 +++++
 pkgs/development/tools/misc/autoconf/default.nix         | 5 +++++
 pkgs/development/tools/misc/automake/automake-1.15.x.nix | 5 +++++
 pkgs/development/tools/misc/libtool/libtool2.nix         | 4 ++++
 5 files changed, 24 insertions(+)

diff --git a/pkgs/development/tools/misc/autoconf/2.13.nix b/pkgs/development/tools/misc/autoconf/2.13.nix
index d47483376261..d4bd1e6763f2 100644
--- a/pkgs/development/tools/misc/autoconf/2.13.nix
+++ b/pkgs/development/tools/misc/autoconf/2.13.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
   nativebuildInputs = [ lzma ];
   buildInputs = [ m4 perl ];
 
+  configureFlags = [
+    "PERL=${perl}/bin/perl"
+    "M4=${m4}/bin/m4"
+  ];
+
   doCheck = true;
 
   # Don't fixup "#! /bin/sh" in Autoconf, otherwise it will use the
diff --git a/pkgs/development/tools/misc/autoconf/2.64.nix b/pkgs/development/tools/misc/autoconf/2.64.nix
index 9e70833e008f..d60866b772c5 100644
--- a/pkgs/development/tools/misc/autoconf/2.64.nix
+++ b/pkgs/development/tools/misc/autoconf/2.64.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ m4 perl ];
 
+  configureFlags = [
+    "PERL=${perl}/bin/perl"
+    "M4=${m4}/bin/m4"
+  ];
+
   # Work around a known issue in Cygwin.  See
   # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
   # details.
diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 472f437978bf..4cc77ac9fe46 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ m4 perl ];
 
+  configureFlags = [
+    "PERL=${perl}/bin/perl"
+    "M4=${m4}/bin/m4"
+  ];
+
   # Work around a known issue in Cygwin.  See
   # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
   # details.
diff --git a/pkgs/development/tools/misc/automake/automake-1.15.x.nix b/pkgs/development/tools/misc/automake/automake-1.15.x.nix
index d6399e128a39..2df65eeff776 100644
--- a/pkgs/development/tools/misc/automake/automake-1.15.x.nix
+++ b/pkgs/development/tools/misc/automake/automake-1.15.x.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl autoconf ];
 
+  configureFlags = [
+    "AUTOCONF=${autoconf}/bin/autoconf"
+    "PERL=${perl}/bin/perl"
+  ];
+
   setupHook = ./setup-hook.sh;
 
   # Disable indented log output from Make, otherwise "make.test" will
diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index bf134c459d97..3be337b09ffa 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl help2man ];
   propagatedBuildInputs = [ m4 ];
 
+  configureFlags = [
+    "M4=${m4}/bin/m4"
+  ];
+
   # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
   # "fixed" path in generated files!
   dontPatchShebangs = true;

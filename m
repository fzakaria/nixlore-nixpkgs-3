From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugseverywhere: Fixes
Date: Fri, 18 Nov 2016 09:43:11 +0000
Message-ID: <20517.patch.3d9f145d34ed@nixpkgs.nixlore.dev>
In-Reply-To: <20517@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517/commits/3d9f145d34ed3e4a2c2e0f9c97759f05f021cde3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* contain "libbe"
* Remove bugseverywhere from python-packages.nix, move it to
  all-packages.nix
* Use python2 only
* Use propagatedBuildInputs
* Use postInstall instead of installPhase
---
 .../bugseverywhere/default.nix                | 20 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/bugseverywhere/default.nix b/pkgs/applications/version-management/bugseverywhere/default.nix
index cc4edd54b560..fabbfb442c48 100644
--- a/pkgs/applications/version-management/bugseverywhere/default.nix
+++ b/pkgs/applications/version-management/bugseverywhere/default.nix
@@ -1,9 +1,10 @@
-{ stdenv, pythonPackages, fetchurl }:
+{ stdenv, python2Packages, fetchurl }:
 
 #
-# Upstream stopped development of this package. If this package does not build
-# anymore, feel free to remove it by reverting the appropriate patch
-# (git log --grep bugseverywhere)
+# Note that there is a github mirror at
+# https://github.com/aaiyer/bugseverywhere/
+# which is ahead of this very package, so upgrading to a newer version might be
+# possible even if bugseverywhere-1.1.1 is broken (on pypi or elsewhere).
 #
 pythonPackages.buildPythonApplication rec {
     version = "1.1.1";
@@ -18,7 +19,16 @@ pythonPackages.buildPythonApplication rec {
     # There are no tests in the repository.
     doCheck = false;
 
-    buildInputs = with pythonPackages; [
+    postInstall = ''
+      mkdir -p $out/{${pythonPackages.python.sitePackages},bin}/
+      cp libbe* -r $out/${pythonPackages.python.sitePackages}/
+
+      cp be $out/bin/
+      chmod +x $out/bin/be
+    '';
+
+
+    propagatedBuildInputs = with pythonPackages; [
         jinja2
         cherrypy
     ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb5c9f055e26..681ac3755283 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -498,6 +498,8 @@ in
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
 
+  bugseverywhere = callPackage ../applications/version-management/bugseverywhere { };
+
   djmount = callPackage ../tools/filesystems/djmount { };
 
   elvish = callPackage ../shells/elvish { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c971c926619c..a3d42c5ea538 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -138,8 +138,6 @@ in {
 
   breathe = callPackage ../development/python-modules/breathe { };
 
-  bugseverywhere = callPackage ../applications/version-management/bugseverywhere {};
-
   dbf = buildPythonPackage rec {
     name = "dbf-0.94.003";
     disabled = isPy3k;

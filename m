From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfda: init at 0.2.1
Date: Tue, 28 Jan 2020 21:28:22 +0000
Message-ID: <72875.c579464629@nixpkgs.nixlore.dev>
In-Reply-To: <72875@nixpkgs.nixlore.dev>
References: <72875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72875#issuecomment-579464629
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing wrapQtAppsHook
```diff
diff --git a/pkgs/applications/science/misc/pyfda/default.nix b/pkgs/applications/science/misc/pyfda/default.nix
index 791b4be1454..e325a05e80d 100644
--- a/pkgs/applications/science/misc/pyfda/default.nix
+++ b/pkgs/applications/science/misc/pyfda/default.nix
@@ -1,15 +1,16 @@
-{ lib, buildPythonApplication, fetchPypi, numpy, scipy, matplotlib, pyqt5, docutils, nmigen }:
+{ lib, python3Packages, wrapQtAppsHook }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pyfda";
   version = "0.2.1";
 
-  src = fetchPypi {
+  src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "11whn2hhr0szbzpmly2p47prvsm2rhizf60iz3pfgkbrnrjs7mhv";
   };
 
-  propagatedBuildInputs = [ numpy scipy matplotlib pyqt5 docutils nmigen ];
+  nativeBuildInputs = [ wrapQtAppsHook ];
+  propagatedBuildInputs = with python3Packages; [ numpy scipy matplotlib pyqt5 docutils nmigen ];
 
   patches = [ ./nmigen.diff ];
   postPatch = ''
@@ -28,6 +29,10 @@ buildPythonApplication rec {
     export HOME=`mktemp -d`
   '';
 
+  postInstall = ''
+    wrapQtApp "$out"/bin/pyfdax
+  '';
+
   meta = with lib; {
     description = "Python filter design analysis tool";
     homepage = "https://github.com/chipmuenk/pyfda";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53eb951db7d..bd7a43e3b09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23789,7 +23789,7 @@ in
 
   openmolcas = callPackage ../applications/science/chemistry/openmolcas { };
 
-  pyfda = python3Packages.callPackage ../applications/science/misc/pyfda { };
+  pyfda = libsForQt5.callPackage ../applications/science/misc/pyfda { };
 
   pymol = callPackage ../applications/science/chemistry/pymol { };
 
```

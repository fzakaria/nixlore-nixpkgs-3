From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] quast: use python3Packages, python3
Date: Fri, 18 Dec 2026 23:03:30 +0000
Message-ID: <604439.patch.2018db3dea06@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/2018db3dea06fb7a0ed816c2ea35d36997ce828a
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quast/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qu/quast/package.nix b/pkgs/by-name/qu/quast/package.nix
index 84dbd28329b8..5dfd8a4b7b06 100644
--- a/pkgs/by-name/qu/quast/package.nix
+++ b/pkgs/by-name/qu/quast/package.nix
@@ -3,16 +3,12 @@
   stdenv,
   fetchurl,
   python3Packages,
+  python3,
   zlib,
   bash,
 }:
 
-let
-  pythonPackages = python3Packages;
-  inherit (pythonPackages) python;
-in
-
-pythonPackages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "quast";
   version = "5.3.0";
   format = "other";
@@ -22,7 +18,7 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-rJ26A++dClHXqeLFaCYQTnjzQPYmOjrTk2SEQt68dOw=";
   };
 
-  pythonPath = with pythonPackages; [
+  pythonPath = with python3Packages; [
     simplejson
     joblib
     setuptools
@@ -39,10 +35,10 @@ pythonPackages.buildPythonApplication rec {
   installPhase = ''
     substituteInPlace quast_libs/bedtools/Makefile \
       --replace "/bin/bash" "${bash}/bin/bash"
-    mkdir -p "$out/${python.sitePackages}"
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-    ${python.pythonOnBuildForHost.interpreter} setup.py install \
-      --install-lib=$out/${python.sitePackages} \
+    mkdir -p "$out/${python3.sitePackages}"
+    export PYTHONPATH="$out/${python3.sitePackages}:$PYTHONPATH"
+    ${python3.pythonOnBuildForHost.interpreter} setup.py install \
+      --install-lib=$out/${python3.sitePackages} \
       --prefix="$out"
   '';
 

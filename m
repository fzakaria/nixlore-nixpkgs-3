From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.django_1_8: fix gdal dependency
Date: Fri, 18 Mar 2016 09:00:03 +0000
Message-ID: <14007.patch.1588d4b3a0ba@nixpkgs.nixlore.dev>
In-Reply-To: <14007@nixpkgs.nixlore.dev>
References: <14007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14007/commits/1588d4b3a0bac55445b069d857694e69f69f95f6
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 295aa665935e..dbf476ef410e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7969,7 +7969,9 @@ in modules // {
     };
   };
 
-  django_1_8 = buildPythonPackage rec {
+  django_1_8 =
+  let gdal = (pkgs.gdal.override { pythonPackages = self; });
+  in  buildPythonPackage rec {
     name = "Django-${version}";
     version = "1.8.11";
     disabled = pythonOlder "2.7";
@@ -7979,6 +7981,10 @@ in modules // {
       sha256 = "1yrmlj3h2hp5kc5m11ybya21x2wfr5bqqbkcsw6hknj86pkqn57c";
     };
 
+    patchPhase = ''
+      sed -e 's#    lib_path = None#    lib_path = "${gdal}/lib/libgdal.so"#' -i django/contrib/gis/gdal/libgdal.py
+    '';
+
     # too complicated to setup
     doCheck = false;
 
@@ -7987,6 +7993,8 @@ in modules // {
       wrapPythonProgramsIn $out/bin "$out $pythonPath"
     '';
 
+    propagatedBuildInputs = [ gdal ];
+
     meta = {
       description = "A high-level Python Web framework";
       homepage = https://www.djangoproject.com/;

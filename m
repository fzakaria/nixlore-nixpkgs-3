From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages.django_1_9: fix gdal dependency
Date: Fri, 18 Mar 2016 09:00:02 +0000
Message-ID: <14007.patch.be37a105892f@nixpkgs.nixlore.dev>
In-Reply-To: <14007@nixpkgs.nixlore.dev>
References: <14007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14007/commits/be37a105892f18a55e07b1404cfb67d75434b315
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 693fba6aeba2..295aa665935e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7937,7 +7937,9 @@ in modules // {
     ];
   };
 
-  django_1_9 = buildPythonPackage rec {
+  django_1_9 =
+  let gdal = (pkgs.gdal.override { pythonPackages = self; });
+  in buildPythonPackage rec {
     name = "Django-${version}";
     version = "1.9.4";
     disabled = pythonOlder "2.7";
@@ -7947,6 +7949,10 @@ in modules // {
       sha256 = "1sdxixj4p3wx245dm608bqw5bdabl701qab0ar5wjivyd6mfga5d";
     };
 
+    patchPhase = ''
+      sed -e 's#    lib_path = None#    lib_path = "${gdal}/lib/libgdal.so"#' -i django/contrib/gis/gdal/libgdal.py
+    '';
+
     # patch only $out/bin to avoid problems with starter templates (see #3134)
     postFixup = ''
       wrapPythonProgramsIn $out/bin "$out $pythonPath"
@@ -7955,6 +7961,8 @@ in modules // {
     # too complicated to setup
     doCheck = false;
 
+    propagatedBuildInputs = [ gdal ];
+
     meta = {
       description = "A high-level Python Web framework";
       homepage = https://www.djangoproject.com/;

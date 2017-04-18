From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.scipy: 0.18.1 -> 0.19.0
Date: Tue, 18 Apr 2017 09:02:39 +0000
Message-ID: <24989.patch.1072a6384e87@nixpkgs.nixlore.dev>
In-Reply-To: <24989@nixpkgs.nixlore.dev>
References: <24989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24989/commits/1072a6384e87606815f354b5db0c03ee73d0ebb1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bde08d5c12a..887b661dc09a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23344,7 +23344,7 @@ in {
     gfortran = pkgs.gfortran;
   };
 
-  scipy = self.scipy_0_18;
+  scipy = self.scipy_0_19;
 
   scipy_0_17 = self.buildScipyPackage rec {
     version = "0.17.1";
@@ -23364,6 +23364,15 @@ in {
     numpy = self.numpy;
   };
 
+  scipy_0_19 = self.buildScipyPackage rec {
+    version = "0.19.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/s/scipy/scipy-${version}.zip";
+      sha256 = "4190d34bf9a09626cd42100bbb12e3d96b2daf1a8a3244e991263eb693732122";
+    };
+    numpy = self.numpy;
+  };
+
   scikitimage = buildPythonPackage rec {
     name = "scikit-image-${version}";
     version = "0.12.3";

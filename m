From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.numpy: use openblas_2_14
Date: Thu, 04 Feb 2016 20:38:01 +0000
Message-ID: <12826.patch.73e9cb9748bd@nixpkgs.nixlore.dev>
In-Reply-To: <12826@nixpkgs.nixlore.dev>
References: <12826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12826/commits/73e9cb9748bdd5e3343972aafd094669d629ff3a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65a8279ec92d..16fc9ad808c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12507,7 +12507,7 @@ in modules // {
 
   buildNumpyPackage = callPackage ../development/python-modules/numpy.nix {
     gfortran = pkgs.gfortran;
-    blas = pkgs.openblasCompat;
+    blas = pkgs.openblasCompat_2_14;
   };
 
   numpy = self.numpy_1_10;

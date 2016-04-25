From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.qutip: use numpy.blas
Date: Mon, 25 Apr 2016 15:58:45 +0000
Message-ID: <14975.patch.291ec17c5872@nixpkgs.nixlore.dev>
In-Reply-To: <14975@nixpkgs.nixlore.dev>
References: <14975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14975/commits/291ec17c5872a1d197581c40f8b71ca6921a40fe
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 429acdd63473..62aafc3f6520 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18717,7 +18717,7 @@ in modules // {
     propagatedBuildInputs = with self; [ numpy scipy matplotlib pyqt4
       cython ];
 
-    buildInputs = [ pkgs.gcc pkgs.qt4 pkgs.blas self.nose ];
+    buildInputs = [ pkgs.gcc pkgs.qt4 numpy.blas self.nose ];
 
     meta = {
       description = "QuTiP - Quantum Toolbox in Python";

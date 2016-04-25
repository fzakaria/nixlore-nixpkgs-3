From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.numpy: don't propagate blas
Date: Mon, 25 Apr 2016 15:58:43 +0000
Message-ID: <14975.patch.983f300d7485@nixpkgs.nixlore.dev>
In-Reply-To: <14975@nixpkgs.nixlore.dev>
References: <14975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14975/commits/983f300d74852b5a4a810085a508d413d9c56a1f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy.nix b/pkgs/development/python-modules/numpy.nix
index 141c8b14fa6d..0276d9ede3dd 100644
--- a/pkgs/development/python-modules/numpy.nix
+++ b/pkgs/development/python-modules/numpy.nix
@@ -9,8 +9,8 @@ in buildPythonPackage (args // rec {
   name = "numpy-${version}";
 
   disabled = isPyPy;
-  buildInputs = args.buildInputs or [ gfortran nose ];
-  propagatedBuildInputs = args.propagatedBuildInputs or [ passthru.blas ];
+  buildInputs = args.buildInputs or [ gfortran nose passthru.blas ];
+  propagatedBuildInputs = args.propagatedBuildInputs or [ ];
 
   preConfigure = ''
     sed -i 's/-faltivec//' numpy/distutils/system_info.py

From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] numpy: enable on pypy (without tests) Some tests fail according to PyPy docs: http://doc.pypy.org/en/latest/faq.html#should-i-install-numpy-or-numpypy
Date: Thu, 10 Jan 2019 19:12:57 +0000
Message-ID: <53771.patch.f9cff8aac7bf@nixpkgs.nixlore.dev>
In-Reply-To: <53771@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771/commits/f9cff8aac7bf436d79f7cbf885110ec3d92c6190
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index d66cbd77bbc5..5efca68500a4 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -24,7 +24,6 @@ in buildPythonPackage rec {
     sha256 = "3d734559db35aa3697dadcea492a423118c5c55d176da2f3be9c98d4803fc2a7";
   };
 
-  disabled = isPyPy;
   nativeBuildInputs = [ gfortran pytest ];
   buildInputs = [ blas ];
 
@@ -58,6 +57,8 @@ in buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
+  doCheck = !isPyPy;
+  
   checkPhase = ''
     runHook preCheck
     pushd dist

From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python scitkitlearn: fix segmentation fault by reverting to openblas 0.2.14, fixes #10983
Date: Mon, 09 Nov 2015 19:02:39 +0000
Message-ID: <10928.patch.6803bf94df7a@nixpkgs.nixlore.dev>
In-Reply-To: <10928@nixpkgs.nixlore.dev>
References: <10928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10928/commits/6803bf94df7a707377fabc78fba716f0591a8b53
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f0312307c98..4a831fd6af17 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15678,7 +15678,16 @@ let
   };
 
 
-  scikitlearn = buildPythonPackage rec {
+  scikitlearn = let
+    openblas = pkgs.openblas.overrideDerivation (oldAttrs: rec {
+      name = "openblas-${version}";
+      version = "0.2.14";
+      src = pkgs.fetchurl {
+        url = "https://github.com/xianyi/OpenBLAS/archive/v${version}.tar.gz";
+        sha256 = "2411c4f56f477b42dff54db2b7ffc0b7cf53bb9778d54982595c64cc69c40fc1";
+      };
+    });
+  in buildPythonPackage rec {
     name = "scikit-learn-${version}";
     version = "0.17";
     disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
@@ -15689,7 +15698,7 @@ let
     };
 
     buildInputs = with self; [ nose pillow pkgs.gfortran pkgs.glibcLocales ];
-    propagatedBuildInputs = with self; [ numpy scipy pkgs.openblas ];
+    propagatedBuildInputs = with self; [ numpy scipy openblas ];
 
     buildPhase = ''
       ${self.python.interpreter} setup.py build_ext -i --fcompiler='gnu95'

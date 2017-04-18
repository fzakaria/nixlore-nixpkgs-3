From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pythonPackages.numpy: 1.11.3 -> 1.12.1
Date: Tue, 18 Apr 2017 09:02:40 +0000
Message-ID: <24989.patch.f6c2248052b5@nixpkgs.nixlore.dev>
In-Reply-To: <24989@nixpkgs.nixlore.dev>
References: <24989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24989/commits/f6c2248052b50b67919821f2f6d5de88311531f5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 887b661dc09a..6d0b62d24cb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16326,7 +16326,7 @@ in {
     blas = pkgs.openblasCompat;
   };
 
-  numpy = self.numpy_1_11;
+  numpy = self.numpy_1_12;
 
   numpy_1_10 = self.buildNumpyPackage rec {
     version = "1.10.4";
@@ -16344,6 +16344,14 @@ in {
     };
   };
 
+  numpy_1_12 = self.buildNumpyPackage rec {
+    version = "1.12.1";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/n/numpy/numpy-${version}.zip";
+      sha256 = "a65266a4ad6ec8936a1bc85ce51f8600634a31a258b722c9274a80ff189d9542";
+    };
+  };
+
   numpydoc = buildPythonPackage rec {
     pname = "numpydoc";
     name = "${pname}-${version}";

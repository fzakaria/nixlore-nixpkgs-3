From: "James Kent" <jameschristopherkent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added astropy to nixpkgs.
Date: Wed, 07 Jun 2017 09:18:53 +0000
Message-ID: <26442.patch.f3caa306e70b@nixpkgs.nixlore.dev>
In-Reply-To: <26442@nixpkgs.nixlore.dev>
References: <26442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26442/commits/f3caa306e70ba728e4bc8504bcf1fe36806e088c
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astropy/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/astropy/default.nix

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
new file mode 100644
index 000000000000..a4ba7833daf1
--- /dev/null
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchurl
+, stdenv 
+, python3Packages
+, buildPythonPackage }:
+
+buildPythonPackage rec {
+    name = "astropy";
+    version = "1.3.3";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/f2/ad/110f13061ca68f3397216c2716b6687efab4d85e59366d94414c92274554/astropy-1.3.3.tar.gz";
+      sha256 = "ed093e033fcbee5a3ec122420c3376f8a80f74663214560727d3defe82170a99";      
+  };
+  doCheck = false;
+  buildInputs = with python3Packages; [ numpy ];
+
+
+  meta = {
+    description = "Astronomy/Astrophysics library for Python";
+    homepage = "http://www.astropy.org";
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ KentJames ];
+  };
+  }
+
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a1d8932972f..060dc86a15f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -141,6 +141,8 @@ in {
 
   asn1crypto = callPackage ../development/python-modules/asn1crypto { };
 
+  astropy = callPackage ../development/python-modules/astropy {  };
+
   automat = callPackage ../development/python-modules/automat { };
 
   # packages defined elsewhere

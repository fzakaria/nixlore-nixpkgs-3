From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.jupyterlab_launcher: init
Date: Wed, 11 Apr 2018 05:44:44 +0000
Message-ID: <38724.patch.29c55224d2f1@nixpkgs.nixlore.dev>
In-Reply-To: <38724@nixpkgs.nixlore.dev>
References: <38724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38724/commits/29c55224d2f147ddad885b01ffd519b9b11716e2
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ca134a413f9..2ea7fd43374e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5208,6 +5208,26 @@ in {
     };
   };
 
+  jupyterlab_launcher = buildPythonPackage rec {
+    name = "jupyterlab_launcher-${version}";
+    version = "0.10.5";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/j/jupyterlab_launcher/${name}.tar.gz";
+      sha256 = "1v1ir182zm2dl14lqvqjhx2x40wnp0i32n6rldxnm1allfpld1n7";
+    };
+
+    propagatedBuildInputs = with self; [ notebook jsonschema ];
+
+    doCheck = false;
+
+    meta = {
+      description = "This package is used to launch an application built using JupyterLab.";
+      license = with licenses; [ bsd3 ];
+      homepage = "http://jupyter.org/";
+    };
+  };
+
   PyLTI = callPackage ../development/python-modules/pylti { };
 
   lmdb = buildPythonPackage rec {

From: "root" <francesco.carzaniga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dask-ml: 0.11.0->1.0.0
Date: Mon, 14 Oct 2019 20:36:23 +0000
Message-ID: <71141.patch.354ecd10b32a@nixpkgs.nixlore.dev>
In-Reply-To: <71141@nixpkgs.nixlore.dev>
References: <71141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71141/commits/354ecd10b32ac362ea5e93647021495f61d3e1e5
X-GitHub-Login: francescocarzaniga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-ml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
index 48a545789db8..8ff3418f95d9 100644
--- a/pkgs/development/python-modules/dask-ml/default.nix
+++ b/pkgs/development/python-modules/dask-ml/default.nix
@@ -19,16 +19,16 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.11.0";
+  version = "1.0.0";
   pname = "dask-ml";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a9e8e69494560dc23534adb236e88b3b21dc30a156648453c9c6e4b27ff2df96";
+    sha256 = "dde926478653bd03a3fbc501d3873a1534836608217b94d04320d1e1c07e59dc";
   };
 
   checkInputs = [ pytest xgboost tensorflow joblib distributed ];
-  propagatedBuildInputs = [ dask numpy toolz numba pandas scikitlearn scipy dask-glm six multipledispatch packaging ];
+  propagatedBuildInputs = [ distributed dask numpy toolz numba pandas scikitlearn scipy dask-glm six multipledispatch packaging ];
 
   # dask-ml has some heavy test requirements
   # and requires some very new packages

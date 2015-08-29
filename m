From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-packages dask: init at 0.7.0
Date: Sat, 29 Aug 2015 11:04:55 +0000
Message-ID: <9519.patch.12553227d2a6@nixpkgs.nixlore.dev>
In-Reply-To: <9519@nixpkgs.nixlore.dev>
References: <9519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9519/commits/12553227d2a611aac851d6e04cf66540a966186d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34be9dc338a0..87e9366a743a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2719,6 +2719,24 @@ let
       license = "BSD-style";
     };
   });
+  
+  dask = buildPythonPackage rec {
+    name = "dask-${version}";
+    version = "0.7.0";
+    
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/dask/${name}.tar.gz";
+      sha256 = "3b48646e9e66ec21a6885700d39ea90e2c2a7ad5d26773a8413b570eb1a67b3e";
+    };
+    
+    propagatedBuildInputs = with self; [numpy toolz dill];
+    
+    meta = {
+      description = "Minimal task scheduling abstraction";
+      homepage = "http://github.com/ContinuumIO/dask/";
+      licenses = licenses.bsd3;
+    };
+  };
 
   datashape = buildPythonPackage rec {
     name = "datashape-${version}";

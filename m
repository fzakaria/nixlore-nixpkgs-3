From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pythonPackages.rospkg: init at 1.0.38
Date: Mon, 18 Apr 2016 09:53:51 +0000
Message-ID: <14798.patch.5b4b7bef288f@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/5b4b7bef288fe7daa1cd67ee6d54be2110d464cb
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc488960c4bc..e4ee10105e09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19227,7 +19227,26 @@ in modules // {
      };
   };
 
+  rospkg = buildPythonPackage rec {
+    version = "1.0.38";
+    name = "rospkg-${version}";
 
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/rospkg/rospkg-${version}.tar.gz";
+      sha256 = "0clc7c8y0l8kjn1006pg72w9iy2sg2pj1ha07mrlkzmjny7lfjvp";
+    };
+
+    propagatedBuildInputs = with self; [ pyyaml ];
+
+    # No test suite
+    doCheck = false;
+
+    meta = {
+      description = "ROS package library";
+      homepage = http://wiki.ros.org/rospkg;
+      license = licenses.bsd3;
+    };
+  };
 
   routes = buildPythonPackage rec {
     name = "routes-1.12.3";

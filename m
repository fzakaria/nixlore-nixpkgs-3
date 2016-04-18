From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pythonPackages.catkin_pkg: init at 0.2.8
Date: Mon, 18 Apr 2016 09:53:49 +0000
Message-ID: <14798.patch.7401a46f48bb@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/7401a46f48bb9e660b51529bc8be7eef65414b6c
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bcf655efe69..7ef38757ef3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2936,6 +2936,27 @@ in modules // {
     };
   };
 
+  catkin_pkg = buildPythonPackage rec {
+    name = "catkin_pkg-${version}";
+    version = "0.2.8";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/c/catkin_pkg/catkin_pkg-${version}.tar.gz";
+      sha256 = "034kbkmiicg82mzhp684v2vr64z7w758ddf84z308ndiz20x7ljg";
+    };
+
+    propagatedBuildInputs = with self; [ argparse dateutil docutils ];
+
+    # There are no tests
+    doCheck = false;
+
+    meta = {
+      homepage = http://wiki.ros.org/catkin_pkg;
+      description = "Library for retrieving information about catkin packages.";
+      license = licenses.bsd3;
+    };
+  };
+
   CDDB = buildPythonPackage rec {
     name = "CDDB-1.4";
 

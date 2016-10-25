From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.mayavi: init at 4.5.0
Date: Tue, 25 Oct 2016 11:59:36 +0000
Message-ID: <19853.patch.8552a1deaf1f@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/8552a1deaf1f975ce51508b434aa5f5b9490ee90
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77ec214df5c4..fd2c843cc8ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12675,6 +12675,25 @@ in {
     inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
   };
 
+  mayavi = buildPythonPackage rec {
+    name = "mayavi-${version}";
+    version = "4.5.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/mayavi/${name}.tar.gz";
+      sha256 = "363dbd127477d9a6a7558ef852ecfe48f4688c3f631c1ede2dead78115e8f0a8";
+    };
+
+    buildInputs = [ pkgs.vtk ];
+    propagatedBuildInputs = with self; [ apptools traits traitsui numpy ];
+
+    meta = {
+      description = "The Mayavi scientific data 3-dimensional visualizer";
+      homepage = http://docs.enthought.com/mayavi/mayavi/;
+      license = licenses.bsd3;
+      maintainer = with maintainers; [ fridh ];
+    };
+  };
 
   mccabe = callPackage ../development/python-modules/mccabe { };
 

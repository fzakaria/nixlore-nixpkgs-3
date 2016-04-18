From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pythonPackages.rosinstall_generator: init at 0.1.11
Date: Mon, 18 Apr 2016 09:53:56 +0000
Message-ID: <14798.patch.1ea5f2fb1d5b@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/1ea5f2fb1d5bcdecc43b5b1d46ae59d1c9f60597
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2aae40e5c5a1..cca7a7af38cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19271,6 +19271,27 @@ in modules // {
     };
   };
 
+  rosinstall_generator = buildPythonPackage rec {
+    version = "0.1.11";
+    name = "rosinstall_generator-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/rosinstall_generator/rosinstall_generator-${version}.tar.gz";
+      sha256 = "0qgigpy7r81rfcwg7qb2fkwxxkijcclrzjhfwc84dw1x8p589dz6";
+    };
+
+    propagatedBuildInputs = with self; [ argparse catkin_pkg distribute rosdistro rospkg ];
+
+    # No test suite
+    doCheck = false;
+
+    meta = {
+      description = "A tool to generator rosinstall files";
+      homepage = http://wiki.ros.org/rosinstall_generator;
+      license = licenses.bsd3;
+    };
+  };
+
   rospkg = buildPythonPackage rec {
     version = "1.0.38";
     name = "rospkg-${version}";

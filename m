From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pythonPackages.rosinstall: init at 0.7.7
Date: Mon, 18 Apr 2016 09:53:57 +0000
Message-ID: <14798.patch.4c256e82534e@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/4c256e82534e059d260057dd1b95954f586eaefc
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cca7a7af38cc..6e10e6ca087a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19271,6 +19271,27 @@ in modules // {
     };
   };
 
+  rosinstall = buildPythonPackage rec {
+    version = "0.7.7";
+    name = "rosinstall-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/rosinstall/rosinstall-${version}.tar.gz";
+      sha256 = "1b91bcsrdv5vydbpibmddm835v5g7m3hn886fzraj6bpqqipkym0";
+    };
+
+    propagatedBuildInputs = with self; [ catkin_pkg rosdistro vcstools wstool ];
+
+    # No test suite
+    doCheck = false;
+
+    meta = {
+      description = "The installer for ROS";
+      homepage = http://wiki.ros.org/rosinstall;
+      license = licenses.bsd3;
+    };
+  };
+
   rosinstall_generator = buildPythonPackage rec {
     version = "0.1.11";
     name = "rosinstall_generator-${version}";

From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pythonPackages.rosdep: init at 0.11.4
Date: Mon, 18 Apr 2016 09:53:55 +0000
Message-ID: <14798.patch.b120ec647b9a@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/b120ec647b9a8d92d70a765a58882d1453053b93
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26e6394920a6..2aae40e5c5a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19227,6 +19227,29 @@ in modules // {
      };
   };
 
+  rosdep = buildPythonPackage rec {
+    version = "0.11.4";
+    name = "rosdep-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/rosdep/rosdep-${version}.tar.gz";
+      sha256 = "1f4br1sq9shg5lh2s7vvzgchi8vf8l8s25pvqldqnya5096ivwz4";
+    };
+
+    buildInputs = with self; [ mock ];
+
+    propagatedBuildInputs = with self; [ rosdistro ];
+
+    # Some tests require network access
+    doCheck = false;
+
+    meta = {
+      description = "rosdep package manager abstrction tool for ROS";
+      homepage = http://wiki.ros.org/rosdep;
+      license = licenses.bsd3;
+    };
+  };
+
   rosdistro = buildPythonPackage rec {
     version = "0.4.7";
     name = "rosdistro-${version}";

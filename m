From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pythonPackages.rosdistro: init at 0.4.7
Date: Mon, 18 Apr 2016 09:53:54 +0000
Message-ID: <14798.patch.f65c010ad585@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/f65c010ad585ccf1b4c9d8928e7bd73b7127bddf
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99d54de153e5..26e6394920a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19227,6 +19227,27 @@ in modules // {
      };
   };
 
+  rosdistro = buildPythonPackage rec {
+    version = "0.4.7";
+    name = "rosdistro-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/rosdistro/rosdistro-${version}.tar.gz";
+      sha256 = "1i7d3qv3bgfqc2pdcf2jzvmrxq64wx404mvddyghir6fdcrmfizl";
+    };
+
+    propagatedBuildInputs = with self; [ catkin_pkg rospkg ];
+
+    # No test suite
+    doCheck = false;
+
+    meta = {
+      description = "A tool to work with rosdistro files";
+      homepage = http://wiki.ros.org/rosdistro;
+      license = licenses.bsd3;
+    };
+  };
+
   rospkg = buildPythonPackage rec {
     version = "1.0.38";
     name = "rospkg-${version}";

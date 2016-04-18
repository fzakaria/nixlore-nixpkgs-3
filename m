From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.wstool: init at 0.1.12
Date: Mon, 18 Apr 2016 09:53:53 +0000
Message-ID: <14798.patch.c657aabb8fdf@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/c657aabb8fdf1d2d812e7ae3a8756f5a1aef1af8
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2ec4e66588b..99d54de153e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22760,6 +22760,27 @@ in modules // {
     };
   };
 
+  wstool = buildPythonPackage rec {
+    name = "wstool-${version}";
+    version = "0.1.12";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/w/wstool/wstool-${version}.tar.gz";
+      sha256 = "0vrf3sfkadmzb3kz2p8nvq7sa2bbwwczldprfm1x5hifv93w21r5";
+    };
+
+    propagatedBuildInputs = with self; [ vcstools ];
+
+    # No test suite.
+    doCheck = false;
+
+    meta = {
+      description = "workspace multi-SCM commands";
+      homepage = http://wiki.ros.org/wstool;
+      license = licenses.bsd3;
+    };
+  };
+
   wxPython = self.wxPython28;
 
   wxPython28 = import ../development/python-modules/wxPython/2.8.nix {

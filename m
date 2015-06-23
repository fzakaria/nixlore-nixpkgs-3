From: "Erik Hahn" <erik_hahn@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypeg2: init at 2.15.1
Date: Tue, 23 Jun 2015 01:52:54 +0000
Message-ID: <8469.patch.d9085b845ea0@nixpkgs.nixlore.dev>
In-Reply-To: <8469@nixpkgs.nixlore.dev>
References: <8469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8469/commits/d9085b845ea0c8c0faf0d4b8144462bbf2f6ed6a
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1469bfcbcfd7..cf8e91ee1874 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16043,5 +16043,21 @@ let
     };
   };
 
+  pypeg2 = buildPythonPackage rec {
+    version = "2.15.1";
+    name = "pypeg2-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pyPEG2/pyPEG2-${version}.tar.gz";
+      sha256 = "f4814a5f9c84bbb0794bef8d2a5871f4aed25366791c55e2162681873ad8bd21";
+    };
+
+    meta = {
+      description = "PEG parser interpreter in Python";
+      homepage = http://fdik.org/pyPEG;
+      license = licenses.gpl2;
+    };
+  };
+
 
 }; in pythonPackages

From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python tinycss: init at 0.3
Date: Sat, 31 Oct 2015 11:31:37 +0000
Message-ID: <10743.patch.e6c6b4a765ae@nixpkgs.nixlore.dev>
In-Reply-To: <10743@nixpkgs.nixlore.dev>
References: <10743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10743/commits/e6c6b4a765aed6c2fac53dd11f842641aec10631
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3abf63ad7f2..e2b5bc87db6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2999,6 +2999,24 @@ let
     };
   };
 
+
+  tinycss = buildPythonPackage rec {
+    name = "tinycss-${version}";
+    version = "0.3";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/t/tinycss/${name}.tar.gz";
+      sha256 = "1pichqra4wk86142hqgvy9s5x6c5k5zhy8l9qxr0620pqk8spbd4";
+    };
+
+    meta = {
+      description = "complete yet simple CSS parser for Python";
+      license = licenses.bsd3;
+      homepage = http://pythonhosted.org/tinycss/;
+    };
+  };
+
+
   cssselect = buildPythonPackage rec {
     name = "cssselect-${version}";
     version = "0.9.1";

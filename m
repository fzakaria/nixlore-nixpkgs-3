From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] pythonPackages.phpserialize: init -> 1.3
Date: Wed, 25 Jan 2017 21:58:12 +0000
Message-ID: <22147.patch.9f618d83da17@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/9f618d83da1774aedc0f191ec1fcc74d11b721de
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b52f42e67f11..21d70c57656c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14681,6 +14681,25 @@ in {
     };
   };
 
+  phpserialize = self.buildPythonPackage rec {
+    pname = "phpserialize";
+    version = "1.3";
+    name = "${pname}-${version}";
+
+    doCheck = false;
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/${pname}/${name}.tar.gz";
+      sha256 = "19qgkb9z4zjbjxlpwh2w6pxkz2j3iymnydi69jl0jg905lqjsrxz";
+    };
+
+    meta = {
+      description = "Port of serialize and unserialize functions of php to python";
+      homepage = "http://github.com/mitsuhiko/phpserialize";
+      license = licenses.bsd3;
+    };
+  };
+
   rainbowstream = buildPythonPackage rec {
     name = "rainbowstream-${version}";
     version = "1.3.6";

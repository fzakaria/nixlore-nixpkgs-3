From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.distribute: init at 0.7.3
Date: Mon, 18 Apr 2016 09:53:50 +0000
Message-ID: <14798.patch.3c322f69b46f@nixpkgs.nixlore.dev>
In-Reply-To: <14798@nixpkgs.nixlore.dev>
References: <14798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14798/commits/3c322f69b46f9d0a9203dc0f203bed6bed3575ca
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ef38757ef3c..cc488960c4bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7977,6 +7977,23 @@ in modules // {
     };
   });
 
+  distribute = buildPythonPackage rec {
+    version = "0.7.3";
+    name = "distribute-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/distribute/distribute-${version}.zip";
+      sha256 = "0plc2dkmfd6p8lsqqvl1rryz03pf4i5198igml72zxywb78aiirx";
+    };
+
+    propagatedBuildInputs = with self; [ ];
+
+    meta = {
+      description = "distribute legacy wrapper";
+      homepage = http://packages.python.org/distribute;
+    };
+  };
+
   distutils_extra = buildPythonPackage rec {
     name = "distutils-extra-${version}";
     version = "2.39";

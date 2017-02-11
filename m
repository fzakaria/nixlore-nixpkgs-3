From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] agate-sql: Init at 0.5.0
Date: Sat, 11 Feb 2017 23:49:39 +0000
Message-ID: <22689.patch.aef75984ef58@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689/commits/aef75984ef58dadbc2a41f66fac50e23e47da3b4
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d59ad220bde..d0d0cded2c69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -155,6 +155,26 @@ in {
     };
   };
 
+
+  agate-sql = buildPythonPackage rec {
+    name = "agate-sql-0.5.0";
+
+    meta = {
+      description = "Adds SQL read/write support to agate";
+      homepage    = "https://github.com/wireservice/agate-sql";
+      license     = licenses.mit;
+      maintainers = with maintainers; [ vrthra ];
+    };
+
+    propagatedBuildInputs = with self; [ sqlalchemy agate ];
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/a/agate-sql/${name}.tar.gz";
+      sha256 = "1yrgncxfmpb8vcq25w5jz0nglc03hg6r99skfqy1vmy0sn6p5yp5";
+    };
+  };
+
+
   ansicolor = buildPythonPackage rec {
     name = "ansicolor-${version}";
     version = "0.2.4";

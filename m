From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pythonPackages.isodate: 0.5.4 -> 0.6.0
Date: Thu, 08 Mar 2018 14:51:20 +0000
Message-ID: <36528.patch.3254eb37e80f@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/3254eb37e80f311ee23c9fdb63a67c3659e872bd
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 pkgs/top-level/python-packages.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c27515c6f77..bb13113e0533 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14527,14 +14527,16 @@ in {
   rdflib = callPackage ../development/python-modules/rdflib { };
 
   isodate = buildPythonPackage rec {
-    name = "isodate-${version}";
-    version = "0.5.4";
+    pname = "isodate";
+    version = "0.6.0";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/isodate/${name}.tar.gz";
-      sha256 = "42105c41d037246dc1987e36d96f3752ffd5c0c24834dd12e4fdbe1e79544e31";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1n7jkz68kk5pwni540pr5zdh99bf6ywydk1p5pdrqisrawylldif";
     };
 
+    propagatedBuildInputs = with self; [ six ];
+
     # Judging from SyntaxError
     doCheck = !(isPy3k);
 
@@ -14543,8 +14545,10 @@ in {
     '';
 
     meta = {
-      description = "ISO 8601 date/time parser";
-      homepage = http://cheeseshop.python.org/pypi/isodate;
+      description = "An ISO 8601 date/time/duration parser and formatter";
+      homepage = https://github.com/gweis/isodate/;
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ rubbish ];
     };
   };
 

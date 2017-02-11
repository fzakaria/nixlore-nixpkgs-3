From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] csvkit: 0.9.1 -> 1.0.1
Date: Sat, 11 Feb 2017 23:49:41 +0000
Message-ID: <22689.patch.1d9aa3d6608a@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689/commits/1d9aa3d6608af6838a4fcb43762685b84d279fe0
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d93811812d6..6b82d8c7c123 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2502,15 +2502,17 @@ in {
 
   csvkit = buildPythonPackage rec {
     name = "csvkit-${version}";
-    version = "0.9.1";
-    disabled = isPy3k;
+    version = "1.0.1";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/c/csvkit/${name}.tar.gz";
-      sha256 = "0fprr4wgp0bq8kl5qims88np11af7ahr5bxkrhfwpdgcgdjbiy4j";
+      sha256 = "1ldwwzc6m7b5k46lckc109hcla2f6n32fw7q8k9b94k83vkwcsq4";
     };
 
-    propagatedBuildInputs = with self; [ dateutil_2_2 dbf xlrd sqlalchemy openpyxl_2_2_0_b1 ];
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [ dateutil dbf xlrd sqlalchemy
+      agate agate-sql agate-dbf  agate-excel openpyxl ];
 
     meta = {
       description = "A library of utilities for working with CSV, the king of tabular file formats";

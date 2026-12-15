From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymysql: 1.2.0 -> 1.2.4
Date: Tue, 15 Dec 2026 16:42:27 +0000
Message-ID: <602850.patch.17f2f5fc758b@nixpkgs.nixlore.dev>
In-Reply-To: <602850@nixpkgs.nixlore.dev>
References: <602850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602850/commits/17f2f5fc758bbf493b9ba40e7d4248b64da4a323
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymysql/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
index 043be0719f4d..e8292226967e 100644
--- a/pkgs/development/python-modules/pymysql/default.nix
+++ b/pkgs/development/python-modules/pymysql/default.nix
@@ -1,20 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   cryptography,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymysql";
   version = "1.2.4";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pymysql";
-    inherit version;
-    hash = "sha256-SRVYFluOEfNkTF+c+zDMnJER/9VOU9OqkbmgogviKU8=";
+  src = fetchFromGitHub {
+    owner = "PyMySQL";
+    repo = "PyMySQL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cvM8ykSu0z5QyA8YgrxSB9+HBjH9qsVV5TE36fYfjXg=";
   };
 
   build-system = [ setuptools ];
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kalbasit ];
   };
-}
+})

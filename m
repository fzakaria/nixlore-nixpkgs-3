From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.aws-sam-translator: 1.11.0 -> 1.12.0 fix python-unstable
Date: Wed, 17 Jul 2019 21:15:39 +0000
Message-ID: <65003.patch.541eb4661bfa@nixpkgs.nixlore.dev>
In-Reply-To: <65003@nixpkgs.nixlore.dev>
References: <65003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65003/commits/541eb4661bfad25ff4772467975bfb0b7de307fb
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aws-sam-translator/default.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index a9734745f21c..ab890f803109 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -10,22 +10,22 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "db872c43bdfbbae9fc8c9201e6a7aeb9a661cda116a94708ab0577b46a38b962";
+    sha256 = "0ic9c2smfwp7sm0ahbzvihq3h1snabigfrc4pqv96v21iw5llv2g";
   };
 
-  # Tests are not included in the PyPI package
-  doCheck = false;
-
   propagatedBuildInputs = [
     boto3
     jsonschema
     six
   ] ++ lib.optionals (pythonOlder "3.4") [ enum34 ];
 
+  # infinite recusion cnf-lint depends on aws-sam-translator
+  doCheck = false;
+
   meta = {
     homepage = https://github.com/awslabs/serverless-application-model;
     description = "Python library to transform SAM templates into AWS CloudFormation templates";

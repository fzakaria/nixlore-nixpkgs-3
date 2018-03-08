From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pythonPackages.pydocumentdb: init at 2.3.1
Date: Thu, 08 Mar 2018 14:51:19 +0000
Message-ID: <36528.patch.46079a7a6744@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/46079a7a6744ba22307dc51f309ea7af7b89aeb2
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6cec6f7f5e18..2c27515c6f77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5876,6 +5876,27 @@ in {
     inherit (pkgs.stdenv) mkDerivation;
   };
 
+  pydocumentdb = buildPythonPackage rec {
+    pname = "pydocumentdb";
+    version = "2.3.1";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1x1xkq9a8ib4pwf9h92zdn6s2gpl9v4gp8b32had72jf2p8i9hn1";
+    };
+    propagatedBuildInputs = with self; [
+      mock
+      msrest
+    ];
+    doCheck = false;
+    meta = {
+      description = "Azure DocumentDB Python SDK";
+      homepage =  https://github.com/Azure/azure-documentdb-python;
+      license = licenses.mit;
+      maintainers = with maintainers; [ rubbish ];
+    };
+  };
+
+
   pydotplus = callPackage ../development/python-modules/pydotplus { };
 
   pyhomematic = callPackage ../development/python-modules/pyhomematic { };

From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pythonPackages: inherit toPythonModule
Date: Wed, 21 Feb 2018 19:49:36 +0000
Message-ID: <35290.patch.a08678cc2d67@nixpkgs.nixlore.dev>
In-Reply-To: <35290@nixpkgs.nixlore.dev>
References: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290/commits/a08678cc2d6714a3ab4c855d9ab851e6ea9dce27
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change enables us to call toPythonModules in package definitions.
Cfr following commit: 'jupyter: init standalone package'
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44a270b4db1e..5a70e3f39092 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -114,7 +114,7 @@ let
 
 in {
 
-  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k buildPythonPackage buildPythonApplication;
+  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k buildPythonPackage buildPythonApplication toPythonModule;
   inherit fetchPypi callPackage;
   inherit hasPythonModule requiredPythonModules makePythonPath disabledIf;
 

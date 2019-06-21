From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] pythonPackages.azure-graphrbac: init at 0.61.1
Date: Fri, 21 Jun 2019 11:38:34 +0000
Message-ID: <63612.patch.6d255608136c@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/6d255608136c9830f8104dae3c020465a9da62ce
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-graphrbac/default.nix     | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/azure-graphrbac/default.nix b/pkgs/development/python-modules/azure-graphrbac/default.nix
index c47c10f1418d..8cc52503546d 100644
--- a/pkgs/development/python-modules/azure-graphrbac/default.nix
+++ b/pkgs/development/python-modules/azure-graphrbac/default.nix
@@ -1,19 +1,17 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
+{ lib, buildAzurePythonPackage, fetchPypi
+, azure-common
 , msrest
 , msrestazure
-, azure-common
 }:
 
-buildPythonPackage rec {
-  version = "0.61.0";
+buildAzurePythonPackage rec {
+  version = "0.61.1";
   pname = "azure-graphrbac";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "4ab27db29d730e4d35f420466500f8ee60a26a8151dbd121a6c353ccd9d4ee55";
+    sha256 = "1qmjhpqw0sgy406ij5xyzkffisjah9m1pfz9x54v66bwrbi8msak";
   };
 
   propagatedBuildInputs = [
@@ -29,6 +27,6 @@ buildPythonPackage rec {
     description = "This is the Microsoft Azure Graph RBAC Client Library";
     homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-graphrbac;
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }

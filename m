From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] pythonPackages.azure-mgmt-nspkg: update metadata
Date: Fri, 21 Jun 2019 11:38:18 +0000
Message-ID: <63612.patch.e1dc6cdc734f@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/e1dc6cdc734fbee1b67d2ca675c8e27a4d7a668d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-nspkg/default.nix       | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix b/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
index 8adb60e99aae..f05144e6afb3 100644
--- a/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
@@ -1,6 +1,6 @@
-{ pkgs
-, buildPythonPackage
+{ buildPythonPackage
 , fetchPypi
+, lib
 , azure-nspkg
 , python
 , isPy3k
@@ -18,12 +18,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ azure-nspkg ];
 
+  # no tests
   doCheck = false;
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     description = "Microsoft Azure SDK for Python";
-    homepage = https://github.com/Azure/azure-sdk-for-python;
+    homepage = "https://github.com/Azure/azure-sdk-for-python";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai jonringer mwilsoninsight ];
   };
 }

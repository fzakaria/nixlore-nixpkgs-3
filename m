From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] pythonPackages.azure-mgmt-advisor: init at 2.0.1
Date: Fri, 21 Jun 2019 11:38:24 +0000
Message-ID: <63612.patch.e81f841913d1@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/e81f841913d19a4df140f06b3d944d70a927d1d8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-advisor/default.nix              | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-advisor/default.nix b/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
index c24230952801..1bee4ebbba6a 100644
--- a/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
@@ -1,16 +1,13 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, msrest
-, msrestazure
+{ lib, buildAzureMgmtPythonPackage, fetchPypi, isPy3k, python
 , azure-common
-, isPy3k
 , azure-mgmt-nspkg
+, msrest
+, msrestazure
 }:
 
-buildPythonPackage rec {
-  pname = "azure-mgmt-advisor";
+buildAzureMgmtPythonPackage rec {
   version = "2.0.1";
+  pname = "azure-mgmt-advisor";
 
   src = fetchPypi {
     inherit pname version;
@@ -31,8 +28,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "This is the Microsoft Azure Advisor Client Library";
-    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-mgmt-advisor;
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/advisor/azure-mgmt-advisor";
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }

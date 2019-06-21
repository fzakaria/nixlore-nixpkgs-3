From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.azure-servicemanagment-legacy: fix python3 namespace
Date: Fri, 21 Jun 2019 11:38:16 +0000
Message-ID: <63612.patch.5acc91d9adb2@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/5acc91d9adb267552383abb0e5014b8316a123d9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix b/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
index 6a0c04c58cc9..28cab969364a 100644
--- a/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
+++ b/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
@@ -1,25 +1,22 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
+{ buildAzurePythonPackage
+, fetchPypi
+, lib
+, isPy3k
+, python
 , azure-common
 , requests
 }:
 
-buildPythonPackage rec {
-  version = "0.20.7";
+buildAzurePythonPackage rec {
+  version = "0.20.6";
   pname = "azure-servicemanagement-legacy";
 
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "azure-sdk-for-python";
-    rev = "ab01fc1f23462f130c69f46505524b88101023dc";
-    sha256 = "0w2bm9hkwy1m94l8r2klnpqn4192y8bir3z8bymxgfx9y0b1mn2q";
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "07cq21f9xa7fg8irdmggllmcmzm9j9ywps24jdxwpx6llf7zz0y8";
   };
 
-  preBuild = ''
-    cd ./azure-servicemanagement-legacy
-  '';
-
   propagatedBuildInputs = [
     azure-common
     requests
@@ -30,8 +27,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "This is the Microsoft Azure Service Management Legacy Client Library";
-    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-servicemanagement-legacy;
+    homepage = "https://github.com/Azure/azure-sdk-for-python";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai jonringer mwilsoninsight ];
   };
 }

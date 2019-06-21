From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] pythonPackages.azure-eventgrid: init at 1.3.0
Date: Fri, 21 Jun 2019 11:38:33 +0000
Message-ID: <63612.patch.07e8a6aa75f3@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/07e8a6aa75f319048393a099020fd9f8fd7066e7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-eventgrid/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/azure-eventgrid/default.nix b/pkgs/development/python-modules/azure-eventgrid/default.nix
index 79449c328b0d..31ec8c4020c1 100644
--- a/pkgs/development/python-modules/azure-eventgrid/default.nix
+++ b/pkgs/development/python-modules/azure-eventgrid/default.nix
@@ -1,25 +1,23 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, msrest
+{ lib, buildAzurePythonPackage, fetchPypi
 , azure-common
+, msrest
 , msrestazure
 }:
 
-buildPythonPackage rec {
+buildAzurePythonPackage rec {
+  version = "1.3.0";
   pname = "azure-eventgrid";
-  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "7ebbe1c4266ba176aa4969d9755c08f10b89848ad50fb0bfd16fa82e29234f95";
+    sha256 = "0vn8d1hq1ln9d5k0bssahwrxgipdljvg35cgrrlyrbjrxbv4nb68";
   };
 
   propagatedBuildInputs = [
+    azure-common
     msrest
     msrestazure
-    azure-common
   ];
 
   # has no tests
@@ -27,8 +25,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A fully-managed intelligent event routing service that allows for uniform event consumption using a publish-subscribe model";
-    homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/event-grid?view=azure-python;
+    homepage = "https://docs.microsoft.com/en-us/python/api/overview/azure/event-grid";
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }

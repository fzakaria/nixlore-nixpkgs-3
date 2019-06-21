From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] pythonPackages.azure-batch: init at 7.0.0
Date: Fri, 21 Jun 2019 11:38:26 +0000
Message-ID: <63612.patch.15150a7c081a@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/15150a7c081a8765fba43c71204ca904446a2e7d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-batch/default.nix    | 19 ++++++++-----------
 pkgs/top-level/python-packages.nix            |  4 ++--
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/azure-batch/default.nix b/pkgs/development/python-modules/azure-batch/default.nix
index 35ba2d25d5ab..83e02660664b 100644
--- a/pkgs/development/python-modules/azure-batch/default.nix
+++ b/pkgs/development/python-modules/azure-batch/default.nix
@@ -1,34 +1,31 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, msrest
+{ lib, buildAzurePythonPackage, fetchPypi, isPy3k
 , azure-common
 , msrestazure
 }:
 
-buildPythonPackage rec {
+buildAzurePythonPackage rec {
+  version = "7.0.0";
   pname = "azure-batch";
-  version = "6.0.1";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "d5b0de3db0058cd69baf30e059874094abf865e24ccd82e3cd25f3a48b9676d1";
+    sha256 = "1q8mdjdbz408z2j0y1zxqg9zg8j1v84p0dnh621vq73a2x1g298j";
   };
 
   propagatedBuildInputs = [
-    msrest
-    msrestazure
     azure-common
+    msrestazure
   ];
 
-  # has no tests
+  # tests not included in source package
+  # github repo contains over 80 other azure namespace packages
   doCheck = false;
 
   meta = with lib; {
     description = "This is the Microsoft Azure Batch Client Library";
     homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/batch?view=azure-python;
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd1698663da0..1aad719433f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -275,6 +275,8 @@ in {
 
   azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
 
+  azure-batch = callPackage ../development/python-modules/azure-batch { };
+
   azure-cli-core = callPackage ../development/python-modules/azure-cli-core { };
 
   azure-cli-telemetry = callPackage ../development/python-modules/azure-cli-telemetry { };
@@ -283,8 +285,6 @@ in {
 
   azure-cosmos = callPackage ../development/python-modules/azure-cosmos { };
 
-  azure-batch = callPackage ../development/python-modules/azure-batch { };
-
   azure-cosmosdb-nspkg = callPackage ../development/python-modules/azure-cosmosdb-nspkg { };
 
   azure-cosmosdb-table = callPackage ../development/python-modules/azure-cosmosdb-table { };

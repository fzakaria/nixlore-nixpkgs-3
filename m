From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.azure-storage-common: 1.4.2 -> 2.0.0
Date: Tue, 13 Aug 2019 22:42:37 +0000
Message-ID: <66592.patch.d3dee74bae78@nixpkgs.nixlore.dev>
In-Reply-To: <66592@nixpkgs.nixlore.dev>
References: <66592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66592/commits/d3dee74bae78f2fcf116b80f462392cc288bfc70
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-common/default.nix        | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-common/default.nix b/pkgs/development/python-modules/azure-storage-common/default.nix
index dc7a0c3107c0..6c521ca06f37 100644
--- a/pkgs/development/python-modules/azure-storage-common/default.nix
+++ b/pkgs/development/python-modules/azure-storage-common/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-common";
-  version = "1.4.2";
+  version = "2.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4ec87c7537d457ec95252e0e46477e2c1ccf33774ffefd05d8544682cb0ae401";
+    sha256 = "0227pnbha1npw50p3498y621la8hl272am51ggrvy3xmdxgwv423";
   };
 
   propagatedBuildInputs = [
@@ -25,9 +25,6 @@ buildPythonPackage rec {
     requests
   ] ++ lib.optional (!isPy3k) azure-storage-nspkg;
 
-  # has no tests
-  doCheck = false;
-
   meta = with lib; {
     description = "Client library for Microsoft Azure Storage services containing common code shared by blob, file and queue";
     homepage = https://github.com/Azure/azure-storage-python/tree/master/azure-storage-common;

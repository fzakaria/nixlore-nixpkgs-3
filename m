From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/64] python.pkgs.service-identity: init at 17.0.0
Date: Sat, 02 Sep 2017 08:47:16 +0000
Message-ID: <28884.patch.ef49ba9d1b7c@nixpkgs.nixlore.dev>
In-Reply-To: <28884@nixpkgs.nixlore.dev>
References: <28884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28884/commits/ef49ba9d1b7ccc4bb886901e6d4ea524d46863f7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/service_identity/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/service_identity/default.nix b/pkgs/development/python-modules/service_identity/default.nix
index 69f9d7bf3f5c..d27c4fe2975c 100644
--- a/pkgs/development/python-modules/service_identity/default.nix
+++ b/pkgs/development/python-modules/service_identity/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "service_identity";
-  version = "16.0.0";
+  version = "17.0.0";
   name = "${pname}-${version}";
 
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0dih7i7d36nbllcxgfkvbnaj1wlzhwfnpr4b97dz74czylif4c06";
+    sha256 = "4001fbb3da19e0df22c47a06d29681a398473af4aa9d745eca525b3b2c2302ab";
   };
 
   propagatedBuildInputs = [
@@ -32,4 +32,7 @@ buildPythonPackage rec {
   checkPhase = ''
     py.test
   '';
+
+  # Tests not included in archive
+  doCheck = false;
 }
\ No newline at end of file

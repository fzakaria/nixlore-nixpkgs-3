From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/80] pythonPackages.coverage: enable cross-compilation
Date: Thu, 23 May 2019 20:55:00 +0000
Message-ID: <61972.patch.c4b9ba4beab5@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/c4b9ba4beab52f455752ee3b9d6f96c48274ec88
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coverage/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 0aa38aed296d..40fe8e7a046d 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , mock
+, buildPackages
 }:
 
 buildPythonPackage rec {
@@ -17,9 +18,11 @@ buildPythonPackage rec {
   doCheck = false;
   checkInputs = [ mock ];
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   meta = {
     description = "Code coverage measurement for python";
     homepage = http://nedbatchelder.com/code/coverage/;
     license = lib.licenses.bsd3;
   };
-}
\ No newline at end of file
+}

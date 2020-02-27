From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Move setuptools_scm to nativeBuildInputs
Date: Thu, 27 Feb 2020 14:07:08 +0000
Message-ID: <81184.patch.d138636d5aec@nixpkgs.nixlore.dev>
In-Reply-To: <81184@nixpkgs.nixlore.dev>
References: <81184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81184/commits/d138636d5aec7c91c935910e3b7eb137879bee65
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use fetchFromGitHub instead of fetchgit

move Python packages to propagatedBuildInputs
---
 .../sapi-python-client/default.nix            | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sapi-python-client/default.nix b/pkgs/development/python-modules/sapi-python-client/default.nix
index e977bb1b8bfe..09ed5d08ae84 100644
--- a/pkgs/development/python-modules/sapi-python-client/default.nix
+++ b/pkgs/development/python-modules/sapi-python-client/default.nix
@@ -1,22 +1,21 @@
-{ stdenv, git, setuptools, setuptools_scm, fetchgit, requests, boto3, buildPythonPackage, responses }: 
+{ stdenv, git, setuptools, setuptools_scm, fetchFromGitHub, requests, boto3, buildPythonPackage, responses }: 
 
 buildPythonPackage rec { 
     pname = "sapi-python-client"; 
     version = "0.1.3"; 
 
-    src = fetchgit { 
-        url = "https://github.com/keboola/sapi-python-client.git"; 
-        sha256 = "1zfxz9066ddpdmyxrwvns2v8kjn5dyyqgbiaai05k4ksrrf3zv22"; 
-        rev = "0.1.3"; 
-    }; 
+    src = fetchFromGitHub {
+        owner = "keboola";
+        repo = pname;
+        rev  = version;
+        sha256 = "1xja4v5d30hy26lfys21vcz1lcs88v8mvjxwl2dc3wxx2pzdvcf6";
+    };
 
     doCheck = false; # requires API token and an active keboola bucket
 
-    nativeBuildInputs = [ git ]; 
-
-    propagatedBuildInputs = [ setuptools setuptools_scm ]; 
+    nativeBuildInputs = [ git setuptools_scm ]; 
 
-    buildInputs = [ requests boto3 responses ];
+    propagatedBuildInputs = [ setuptools requests boto3 responses ]; 
 
     meta = with stdenv.lib; { 
         description = "Keboola Connection Storage API client"; 

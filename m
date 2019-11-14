From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 14 Nov 2019 21:46:35 +0000
Message-ID: <73424.patch.5825ee14b968@nixpkgs.nixlore.dev>
In-Reply-To: <73424@nixpkgs.nixlore.dev>
References: <73424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73424/commits/5825ee14b968726f9654d516dd980ef1808de337
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Drew <drewrisinger@users.noreply.github.com>
---
 pkgs/development/tools/yq/default.nix | 19 +++++++++++++------
 pkgs/top-level/all-packages.nix       |  3 +--
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/yq/default.nix b/pkgs/development/tools/yq/default.nix
index 5a1590627a4e..cfca8a32f93f 100644
--- a/pkgs/development/tools/yq/default.nix
+++ b/pkgs/development/tools/yq/default.nix
@@ -1,6 +1,15 @@
-{ lib, buildPythonApplication, fetchPypi
-, pyyaml, xmltodict, jq, argcomplete
-, pytest, coverage, flake8, toml
+{ lib
+, buildPythonApplication
+, fetchPypi
+, argcomplete
+, pyyaml
+, xmltodict
+# Test inputs
+, coverage
+, flake8
+, jq
+, pytest
+, toml
 }:
 
 buildPythonApplication rec {
@@ -19,9 +28,7 @@ buildPythonApplication rec {
    toml
   ];
 
-  checkPhase = ''
-    pytest ./test/test.py
-  '';
+  checkPhase = "pytest ./test/test.py";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba9cec530f07..9ff6c27b2bd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11072,8 +11072,7 @@ in
 
   yq = callPackage ../development/tools/yq {
     inherit (python3Packages)
-    buildPythonApplication fetchPypi pyyaml xmltodict argcomplete pytest
-    coverage flake8 toml;
+    buildPythonApplication fetchPypi argcomplete pyyaml xmltodict pytest coverage flake8 toml;
   };
 
   yq-go = callPackage ../development/tools/yq-go { };

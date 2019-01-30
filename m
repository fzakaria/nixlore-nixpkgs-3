From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] addressing review comments, sans pyparsing version issue
Date: Wed, 30 Jan 2019 16:47:39 +0000
Message-ID: <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
In-Reply-To: <54952@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952/commits/5e7dae619083e73e41978484f113555bea0c2f90
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coconut/default.nix        | 26 ++++++++---------
 .../python-modules/prompt-toolkit/default.nix | 28 -------------------
 pkgs/top-level/python-packages.nix            |  3 --
 3 files changed, 12 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/prompt-toolkit/default.nix

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
index f7f3e516ec07..d0844834ec6f 100644
--- a/pkgs/development/python-modules/coconut/default.nix
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -1,7 +1,7 @@
-{ stdenv
+{ lib
 , buildPythonPackage
-, fetchurl
-, prompt-toolkit
+, fetchPypi
+, prompt_toolkit
 , pygments
 , pyparsing
 }:
@@ -10,23 +10,21 @@ buildPythonPackage rec {
   pname = "coconut";
   version = "1.4.0";
 
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/12/44/83d1db0d6a48a16ae53cc7bfa78e21bbccfc9df598fbc9de49a55df02c57/coconut-1.4.0.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "b192c71022702b60b4c8c8dac06321a4a82e21c237ba2bb71d2edebb7540b8a9";
   };
 
-  doCheck = false;
-
   propagatedBuildInputs = [
     pygments
-    prompt-toolkit
+    prompt_toolkit
     pyparsing
   ];
 
-  meta = with stdenv.lib; {
-    homepage = "http://coconut-lang.org";
-    license = "Apache-2.0";
-    description = "Simple, elegant, Pythonic functional programming.";
-    maintainers = with stdenv.lib.maintainers; [ bbarker ];
+  meta = with lib; {
+    homepage = http://coconut-lang.org;
+    license = licenses.asl20;
+    description = "Simple, elegant, Pythonic functional programming";
+    maintainers = with maintainers; [ bbarker ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
deleted file mode 100644
index c991e983f106..000000000000
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchurl
-, six
-, wcwidth
-}:
-
-buildPythonPackage rec {
-  pname = "prompt-toolkit";
-  version = "2.0.8";
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/0d/f7/571edf48b2e11678fa21245369678815a965bac1d96e09fa60fe365ff79d/prompt_toolkit-2.0.8.tar.gz";
-    sha256 = "c6655a12e9b08edb8cf5aeab4815fd1e1bdea4ad73d3bbf269cf2e0c4eb75d5e";
-  };
-
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    six
-    wcwidth
-  ];
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
-    license = "BSD-3-Clause";
-    description = "Library for building powerful interactive command lines in Python";
-    maintainers = with stdenv.lib.maintainers; [ bbarker ];
-  };
-}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ba50bc7eccb..590fcf5ba0e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1431,9 +1431,6 @@ in {
 
   pretend = callPackage ../development/python-modules/pretend { };
 
-  prompt-toolkit = callPackage ../development/python-modules/prompt-toolkit {};
-
-
   detox = callPackage ../development/python-modules/detox { };
 
   pbkdf2 = callPackage ../development/python-modules/pbkdf2 { };

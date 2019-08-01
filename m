From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-lz4: 2.1.2 -> 2.1.6
Date: Thu, 01 Aug 2019 18:42:31 +0000
Message-ID: <65741.patch.d34f3bf68649@nixpkgs.nixlore.dev>
In-Reply-To: <65741@nixpkgs.nixlore.dev>
References: <65741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65741/commits/d34f3bf686492dd502b2bf11bc9ec394cd3ecba8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-lz4/default.nix       | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-lz4/default.nix b/pkgs/development/python-modules/python-lz4/default.nix
index 544d8f6254d6..c7709c4886d9 100644
--- a/pkgs/development/python-modules/python-lz4/default.nix
+++ b/pkgs/development/python-modules/python-lz4/default.nix
@@ -1,29 +1,30 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestrunner
-, pytest
+, future
+, isPy3k
+, pkgconfig
 , psutil
+, pytest
+, pytestcov
+, pytestrunner
 , setuptools_scm
-, pkgconfig
-, isPy3k
-, future
 }:
 
 buildPythonPackage rec {
   pname = "python-lz4";
-  version = "2.1.2";
+  version = "2.1.6";
 
   # get full repository inorder to run tests
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "1kzzdfkrq9nnlh0wssa6ccncvv0sk4wmhivhgyndjxz6d6przl5d";
+    sha256 = "1gx228946c2w645sh190m7ixfd0zfkdl3i8ybga77jz2sn1chzdi";
   };
 
   buildInputs = [ setuptools_scm pkgconfig pytestrunner ];
-  checkInputs = [ pytest psutil ];
+  checkInputs = [ pytest pytestcov psutil ];
   propagatedBuildInputs = lib.optionals (!isPy3k) [ future ];
 
   # give a hint to setuptools_scm on package version

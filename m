From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! python-language-server: init at 0.16.0
Date: Fri, 03 Nov 2017 10:57:57 +0000
Message-ID: <31180.patch.50026c29934b@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180/commits/50026c29934b2e40ed599a772f1d46168d302d01
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-language-server/default.nix              | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index 46eb7d88b2dc..9e23d9fa9f1f 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -1,7 +1,8 @@
 { stdenv
 , jedi, mccabe, future, futures, rope, tox
 , yapf, pycodestyle, pluggy, pyflakes
-, json-rpc, pydocstyle, pytest
+, json-rpc
+, pydocstyle, pytest, mock, versioneer, autopep8
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
@@ -10,11 +11,11 @@
 buildPythonPackage rec {
 
   pname = "python-language-server";
-  version = "0.16.0";
+  version = "0.18.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1sp9wyna44izw0ygb4m73v5g04fhqbpypkvfc7lqzyb22dp54a2a";
+    sha256 = "0n106b92xdkp9pqk6qrsgh5qm7gvzskyjhkbj4sjj55rkwadsmij";
   };
 
   postPatch = stdenv.lib.optionalString (!pythonOlder "3.0") ''
@@ -32,9 +33,11 @@ buildPythonPackage rec {
     pyflakes
     pluggy
     rope
-  ] ++ stdenv.lib.optionals (pythonOlder "3.0") [ configparser futures ];
+  ]
+  ++ stdenv.lib.optionals (pythonOlder "3.0") [ configparser ]
+  ++ stdenv.lib.optionals (pythonOlder "3.2") [ futures ];
 
-  checkInputs = [ pytest ];
+  checkInputs = [ autopep8 versioneer pytest mock ];
 
   checkPhase = ''
     py.test

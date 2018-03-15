From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Review feedback: pass `xgboost` to the python package
Date: Thu, 15 Mar 2018 00:42:12 +0000
Message-ID: <37046.patch.6c419c215cfe@nixpkgs.nixlore.dev>
In-Reply-To: <37046@nixpkgs.nixlore.dev>
References: <37046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37046/commits/6c419c215cfe479a5f53ad2cc9fad09c7a32d83d
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgboost/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                  | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
index f9f68ac8e3c0..217c823afe57 100644
--- a/pkgs/development/python-modules/xgboost/default.nix
+++ b/pkgs/development/python-modules/xgboost/default.nix
@@ -4,13 +4,13 @@
 , buildPythonPackage
 , nose
 , scipy
-, nativeXgboost ? pkgs.xgboost
+, xgboost
 }:
 
 buildPythonPackage rec {
   name = "xgboost-${version}";
 
-  inherit (nativeXgboost) version src meta;
+  inherit (xgboost) version src meta;
 
   propagatedBuildInputs = [ scipy ];
   checkInputs = [ nose ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     sed "/^LIB_PATH.*/a LIB_PATH = [os.path.relpath(LIB_PATH[0], CURRENT_DIR)]" -i setup.py
     cat <<EOF >xgboost/libpath.py
     def find_lib_path():
-      return ["${nativeXgboost}/lib/${libname}"]
+      return ["${xgboost}/lib/${libname}"]
     EOF
   '';
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcd1fd145274..9220b9e98ca6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20076,7 +20076,9 @@ EOF
     };
   };
 
-  xgboost = callPackage ../development/python-modules/xgboost { };
+  xgboost = callPackage ../development/python-modules/xgboost {
+    xgboost = pkgs.xgboost;
+  };
 
   xkcdpass = buildPythonPackage rec {
     name = "xkcdpass-${version}";

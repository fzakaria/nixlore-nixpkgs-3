From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] wip
Date: Wed, 24 Oct 2018 17:26:19 +0000
Message-ID: <49055.patch.020bd384cbc1@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/020bd384cbc16fe03bc786903b81cc8e223e4e44
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarrow/default.nix        | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index a9322de8bde7..0589aca677e0 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -36,7 +36,7 @@ import sys
 print(sys.path)
 import os
 os.getcwd()
-
+print("sys.path.pop(0) {}".format(sys.path.pop(0)))
 EOF
 cat pyarrow/__init__.py.bak >> pyarrow/__init__.py
   '';
@@ -63,16 +63,32 @@ set -x
 env
 pwd
 cat nix_run_setup
+ls -laR "$out"
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+echo -------------------------------------
+#rm pyarrow/__init__.py
+ls -laR .
   '';
 
-  installCheckPhase = ''
+  checkPhase = ''
     runHook preCheck
 cat >test.py <<EOF
 print(1)
 import pyarrow
 print(2)
-import pyarrow.lib
-print(3)
+#import pyarrow.lib
+#print(3)
 EOF
     ${python.interpreter} test.py
     ${python.interpreter} setup.py test

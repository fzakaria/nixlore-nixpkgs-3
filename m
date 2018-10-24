From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] wip
Date: Wed, 24 Oct 2018 17:26:20 +0000
Message-ID: <49055.patch.5b349b7856f6@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/5b349b7856f6d856deeedd55770f04996c7e704d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 0589aca677e0..8f6ab3d2f1cf 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -33,10 +33,11 @@ buildPythonPackage rec {
 cp pyarrow/__init__.py pyarrow/__init__.py.bak
 cat >pyarrow/__init__.py <<EOF
 import sys
-print(sys.path)
 import os
 os.getcwd()
 print("sys.path.pop(0) {}".format(sys.path.pop(0)))
+print(sys.path)
+from .lib import cpu_count, set_cpu_count
 EOF
 cat pyarrow/__init__.py.bak >> pyarrow/__init__.py
   '';
@@ -63,6 +64,7 @@ set -x
 env
 pwd
 cat nix_run_setup
+find "$out" -print0 | xargs -0 touch -t 7001010000
 ls -laR "$out"
 echo -------------------------------------
 echo -------------------------------------
@@ -78,12 +80,15 @@ echo -------------------------------------
 echo -------------------------------------
 echo -------------------------------------
 #rm pyarrow/__init__.py
+find . -print0 | xargs -0 touch -t 7001010000
 ls -laR .
   '';
 
   checkPhase = ''
     runHook preCheck
 cat >test.py <<EOF
+import sys
+print("test.py: sys.path.pop(0) {}".format(sys.path.pop(0)))
 print(1)
 import pyarrow
 print(2)

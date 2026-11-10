From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: 3.0.7 -> 3.2.2
Date: Tue, 10 Nov 2026 19:26:35 +0000
Message-ID: <586336.patch.6d9c9a0c5c2b@nixpkgs.nixlore.dev>
In-Reply-To: <586336@nixpkgs.nixlore.dev>
References: <586336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586336/commits/6d9c9a0c5c2bd8b54443219ecd5c9b4eb82b8d28
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 8455d16e7c58..15e3a011ed56 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -23,14 +23,14 @@
 let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "duplicity";
-    version = "3.0.7";
+    version = "3.2.2";
     format = "setuptools";
 
     src = fetchFromGitLab {
       owner = "duplicity";
       repo = "duplicity";
       rev = "rel.${version}";
-      hash = "sha256-t2YFp/AuQ9xKZSPmNA/IuQYNOcnPO0l8xhXyLBKSuqA=";
+      hash = "sha256-1kQj2M9iUPozqGjwuEw95hNa5RGun/vj7i8Y5od+cVE=";
     };
 
     patches = [
@@ -47,6 +47,7 @@ let
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # tests try to access these files in the sandbox, but can't deal with EPERM
       substituteInPlace testing/unit/test_globmatch.py \
+        --replace-fail /usr/local/bin /dev \
         --replace-fail /var/log /test/log
       substituteInPlace testing/unit/test_selection.py \
         --replace-fail /usr/bin /dev
@@ -106,6 +107,7 @@ let
       pexpect
       pytestCheckHook
       fasteners
+      pytest-xdist
     ]);
 
     # Prevent double wrapping, let the Python wrapper use the args in preFixup.
@@ -142,6 +144,10 @@ let
       HOME=$PWD/.home
 
       wrapPythonProgramsIn "$PWD/testing/overrides/bin" "''${pythonPath[*]}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # librsync is loaded with ctypes
+      export DYLD_LIBRARY_PATH="${lib.getLib librsync}/lib''${DYLD_LIBRARY_PATH:+:''${DYLD_LIBRARY_PATH}}"
     '';
 
     doCheck = true;

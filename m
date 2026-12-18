From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pylibacl: build from source
Date: Fri, 18 Dec 2026 08:54:51 +0000
Message-ID: <604107.patch.4fcd15067b47@nixpkgs.nixlore.dev>
In-Reply-To: <604107@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107/commits/4fcd15067b47cb111e99fbf6d07e198637e0aeb7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/pylibacl/default.nix       | 42 +++++++++++++------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
index ef94e00dacb6..b63713b304da 100644
--- a/pkgs/development/python-modules/pylibacl/default.nix
+++ b/pkgs/development/python-modules/pylibacl/default.nix
@@ -1,28 +1,46 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pkgs,
+  fetchFromGitHub,
+
+  # build
+  acl,
+  setuptools,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylibacl";
   version = "0.7.3";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-nZ/7WA4MWC1d5ZgIf3X2lARYsjgQxhVSkUPGGxcr+SI=";
+  src = fetchFromGitHub {
+    owner = "iustin";
+    repo = "pylibacl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5R8/U9RNRO+z/SVoiT4pWKV13SP85IFI47w9oCL8Mrw=";
   };
 
-  # ERROR: testExtended (tests.test_acls.AclExtensions)
-  # IOError: [Errno 0] Error
+  build-system = [ setuptools ];
+
+  # Tests require POSIX ACL xattrs`setxattr` is blocked by `filter-syscalls`with EOPNOTSUPP
+  # and a mapped `root` UID `u:root:rw` fails inside the sandbox user namespace with EINVAL
+  # To run the full test suite unsafely (requires a nix trusted user or sudo):
+  #   nix-build -E '(import ./. {}).python3Packages.pylibacl.overridePythonAttrs { doCheck = true; }' --option filter-syscalls false --option sandbox false
   doCheck = false;
 
-  buildInputs = with pkgs; [ acl ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  buildInputs = [ acl ];
 
   meta = {
-    description = "Python extension module for POSIX ACLs, it can be used to query, list, add, and remove ACLs from files and directories under operating systems that support them";
+    changelog = "https://github.com/iustin/pylibacl/blob/${finalAttrs.src.rev}/NEWS.md";
+    description = "Python extension module for POSIX ACLs";
+    longDescription = ''
+      It can be used to query, list, add, and remove ACLs from files and directories under operating systems that support them.
+    '';
     license = lib.licenses.lgpl21Plus;
   };
-}
+})

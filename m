From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyremctl: cleanup
Date: Mon, 28 Dec 2026 06:14:19 +0000
Message-ID: <608362.patch.c035425f9bb3@nixpkgs.nixlore.dev>
In-Reply-To: <608362@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362/commits/c035425f9bb345b809abe97ce62ffd97ac9985b8
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyremctl/default.nix       | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix
index 05d72f42aeb6..e1332e87ae96 100644
--- a/pkgs/development/python-modules/pyremctl/default.nix
+++ b/pkgs/development/python-modules/pyremctl/default.nix
@@ -1,18 +1,27 @@
 {
   buildPythonPackage,
   remctl,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "pyremctl";
-  format = "setuptools";
+  pyproject = true;
+  inherit (remctl) version src;
 
-  inherit (remctl)
-    meta
-    src
-    version
-    ;
-  setSourceRoot = "sourceRoot=$(echo */python)";
+  sourceRoot = "${remctl.src.name}/python";
+
+  build-system = [ setuptools ];
 
   buildInputs = [ remctl ];
+
+  pythonImportsCheck = [ "remctl" ];
+
+  doCheck = false; # requires Kerberos KDC running
+
+  meta = {
+    inherit (remctl.meta) license maintainers;
+    description = "Python bindings for remctl remote command execution";
+    homepage = "https://github.com/rra/remctl/blob/${remctl.src.rev}/python/README";
+  };
 }

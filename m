From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: 4.3.3 -> 4.7.0
Date: Wed, 30 Dec 2026 03:16:12 +0000
Message-ID: <609254.patch.6d99fbef8491@nixpkgs.nixlore.dev>
In-Reply-To: <609254@nixpkgs.nixlore.dev>
References: <609254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609254/commits/6d99fbef8491d7e02e422ad79b15abe59a9cb6d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/filelock/compare/4.3.3...4.7.0

Changelog: https://github.com/tox-dev/filelock/blob/4.7.0/docs/changelog.rst
---
 .../python-modules/filelock/default.nix       | 22 ++++---------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index b32f18df0e74..97b667dcacea 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -14,36 +14,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "4.3.3";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
     tag = finalAttrs.version;
-    hash = "sha256-AI4N1G4CMdUnpzlvcCUCzqQmzK/TsdBl9c/Y3GHKHm4=";
+    hash = "sha256-cA1++e9E/qOjG3TJDrOnOEJc/Bv2rQqx5vcvQ7X2ZAI=";
   };
 
   postPatch =
     # adding python-sbom to build-system would cause infinite recursion
     ''
       substituteInPlace pyproject.toml \
-        --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
-        --replace-fail 'build.hooks.python-sbom = {}' ""
-    ''
-    # 100 threads + FS access, potential for high pressure on low-parallelism systems
-    # https://github.com/tox-dev/filelock/pull/1201
-    # Remove when version >= 4.5.2
-    + ''
-      substituteInPlace tests/core/test_threading.py \
-        --replace-fail '@pytest.mark.timeout(60)' '@pytest.mark.timeout(180)'
-    ''
-    # Add support for atomic file exchanges on powerpc64-linux
-    # https://github.com/tox-dev/filelock/pull/1205
-    # Remove when version >= 4.5.3
-    + ''
-      substituteInPlace src/filelock/_filesystem/_exchange.py \
-        --replace-fail '"ppc64le": 357,' '"ppc64": 357, "ppc64le": 357,'
+        --replace-fail '"python-sbom-backend>=0.1",' "" \
+        --replace-fail 'build-backend = "python_sbom_backend:hatchling"' 'build-backend = "hatchling.build"'
     '';
 
   build-system = [

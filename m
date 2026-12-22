From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Tue, 22 Dec 2026 17:28:57 +0000
Message-ID: <606043.patch.1c24a448531a@nixpkgs.nixlore.dev>
In-Reply-To: <606043@nixpkgs.nixlore.dev>
References: <606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606043/commits/1c24a448531a2283d4e3f6402166685f65425677
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdeldycke/extra-platforms/releases/tag/v15.1.0
https://github.com/kdeldycke/extra-platforms/commit/6d912fb07cf912289b68218822b152f0e3aad59d
---
 .../python-modules/extra-platforms/default.nix           | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix
index e4d244042249..60411a3f6c17 100644
--- a/pkgs/development/python-modules/extra-platforms/default.nix
+++ b/pkgs/development/python-modules/extra-platforms/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extra-platforms";
-  version = "14.0.1";
+  version = "15.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kdeldycke";
     repo = "extra-platforms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y8LFZtkhEdXk7Ueohb//WbSxswoR+L9aTxe0IeM5hn8=";
+    hash = "sha256-TQlMvuLaxW6qPkt9PXq1nAklhGUtXxTxXiaL+hLKthQ=";
   };
 
   build-system = [ uv-build ];
@@ -26,11 +26,6 @@ buildPythonPackage (finalAttrs: {
   # system TLS CA bundle.
   disabledTestMarks = [ "network" ];
 
-  # tests/test_trait.py imports click_extra, which depends on this package, so
-  # the suite cannot run at build time without a cycle. Nothing else in the
-  # module is reachable, pytest failing at collection.
-  disabledTestPaths = [ "tests/test_trait.py" ];
-
   pythonImportsCheck = [ "extra_platforms" ];
 
   meta = {

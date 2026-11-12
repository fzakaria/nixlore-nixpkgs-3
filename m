From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rayforge: 1.11.2 -> 1.14.0
Date: Thu, 12 Nov 2026 16:29:40 +0000
Message-ID: <587263.patch.428958f783fa@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263/commits/428958f783fa1001806f777a44e22c4083502c3c
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112162940.nVbgm6hywTy5II1-_3Y-5Tc3-TooCcR4yvDrWOaZ-Uo@z>

Changelog: https://github.com/barebaric/rayforge/releases/tag/1.14.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ra/rayforge/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rayforge/package.nix b/pkgs/by-name/ra/rayforge/package.nix
index 208573b005ee..249bda1bf094 100644
--- a/pkgs/by-name/ra/rayforge/package.nix
+++ b/pkgs/by-name/ra/rayforge/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rayforge";
-  version = "1.11.2";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barebaric";
     repo = "rayforge";
     tag = finalAttrs.version;
-    hash = "sha256-7aWfU73PipmHkovCZEyBIK+CV3PAGGP/yKmTaYnDqrY=";
+    hash = "sha256-U17FdBJmwCCBxlHNODuBazVBXKqdLvFURrlzfCcAobI=";
   };
 
   # setuptools-git-versioning derives the version from a git repository, which
@@ -78,11 +78,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyserial
     pyvips
     pyyaml
+    raydriver
     raygeo
     ruida-pa
     scipy
     semver
     svgelements
+    threadpoolctl
     trimesh
     vtracer
     websockets
@@ -106,7 +108,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   checkPhase = ''
     runHook preCheck
-    xvfb-run -s '-screen 0 1280x1024x24' pytest
+    # The raydriver daemon lists serial ports in its replies, and the
+    # enumeration panics in the sandbox, which has no /sys/class/tty.
+    xvfb-run -s '-screen 0 1280x1024x24' pytest \
+      --deselect tests/machine/discovery/test_raydriver_channel.py::test_enumerates_devices \
+      --deselect tests/machine/discovery/test_raydriver_channel.py::test_telnet_device_uses_generic_driver
     runHook postCheck
   '';
 

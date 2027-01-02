From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.aiohomematic: 2026.12.14 -> 2026.12.17
Date: Sat, 02 Jan 2027 05:24:01 +0000
Message-ID: <610441.patch.d0f589b46b52@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/d0f589b46b524f2962e3f38e0ec920ced6f24e21
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.12.14...2026.12.17

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.12.17/changelog.md
---
 .../python-modules/aiohomematic/default.nix           | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 740e070dfd18..95ed0913b913 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
   aiohttp,
+  bash,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
   godevccu,
   openccu-data,
+  openssl,
   orjson,
   pydantic,
   pytest-asyncio,
@@ -19,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
-  version = "2026.12.14";
+  version = "2026.12.17";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -28,12 +30,16 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = finalAttrs.version;
-    hash = "sha256-42IqC6VdHa/NTl+ENxp1h55dKBEQ1cRFsaoePJpDVmQ=";
+    hash = "sha256-qENJXVs3YV48+Sei+XPFr0qzTi0nYIx1Iq0Xa78ZhEE=";
   };
 
   postPatch = ''
     test "$(cat .godevccu-version)" = "v${godevccu.version}" \
       || (echo "error: godevccu version does not match .godevccu-version" && exit 1)
+
+    patchShebangs script/install_godevccu.sh
+    substituteInPlace tests/test_install_godevccu.py \
+      --replace-fail '/usr/bin/env bash' '${lib.getExe bash}'
   '';
 
   build-system = [ setuptools ];
@@ -49,6 +55,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     freezegun
     godevccu
+    openssl
     pytest-asyncio
     pytest-xdist
     pytest-socket

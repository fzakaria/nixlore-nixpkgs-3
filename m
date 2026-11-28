From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.riden: disable on Python < 3.14
Date: Sat, 28 Nov 2026 08:38:04 +0000
Message-ID: <594498.patch.392223ed6348@nixpkgs.nixlore.dev>
In-Reply-To: <594498@nixpkgs.nixlore.dev>
References: <594498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594498/commits/392223ed6348203b30cca7d5e91c4e27a4f7302f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/riden/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/riden/default.nix b/pkgs/development/python-modules/riden/default.nix
index 3e7008511271..886de677dfb3 100644
--- a/pkgs/development/python-modules/riden/default.nix
+++ b/pkgs/development/python-modules/riden/default.nix
@@ -1,14 +1,15 @@
 {
   lib,
-  buildPythonPackage,
   bleak,
+  buildPythonPackage,
   fetchFromGitHub,
   modbus-tk,
-  uv-build,
   pytest-asyncio,
   pytestCheckHook,
+  pythonOlder,
   tenacity,
   tmodbus,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -16,6 +17,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.1.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "acc15";
     repo = "riden";

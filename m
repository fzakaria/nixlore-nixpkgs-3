From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.python3Packages.hassfest: hardcode path to ruff
Date: Fri, 01 Jan 2027 00:42:49 +0000
Message-ID: <610002.patch.9f7368012e78@nixpkgs.nixlore.dev>
In-Reply-To: <610002@nixpkgs.nixlore.dev>
References: <610002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610002/commits/9f7368012e78d2a45c89db6032372cd0f41b8afb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hassfest/default.nix             | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/python-modules/hassfest/default.nix b/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
index 142c3d959bcd..ec76e2e81bba 100644
--- a/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
@@ -1,13 +1,16 @@
 {
   buildPythonPackage,
   home-assistant,
+  lib,
 
   # build-system
   setuptools,
 
+  # dependencies
+  ruff,
+
   # tests
   pytestCheckHook,
-  ruff,
 }:
 
 buildPythonPackage {
@@ -18,13 +21,19 @@ buildPythonPackage {
 
   sourceRoot = "${home-assistant.src.name}/packages/hassfest";
 
+  postPatch = ''
+    substituteInPlace hassfest/serializer.py\
+      --replace-fail 'sys.executable, "-m", "ruff"' '"${lib.getExe ruff}"'
+  '';
+
   build-system = [ setuptools ];
 
+  pythonRemoveDeps = [ "ruff" ];
+
   pythonImportsCheck = [ "hassfest" ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    ruff
   ];
 
   meta = home-assistant.meta // {

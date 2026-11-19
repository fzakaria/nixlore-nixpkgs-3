From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] python3Packages.agent-client-protocol: 1.0.0 -> 1.2.0
Date: Thu, 19 Nov 2026 16:44:45 +0000
Message-ID: <590520.patch.1f68e7e13a61@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/1f68e7e13a619d315854379b102733f3a8d67454
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/agentclientprotocol/python-sdk/compare/1.0.0...1.2.0

Changelog: https://github.com/agentclientprotocol/python-sdk/releases/tag/1.2.0
---
 .../agent-client-protocol/default.nix         | 36 ++++++++++++++-----
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index d25a7e8ffd02..19171c8916b6 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -25,27 +25,45 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-p7Q796nFjuutBb6/cfJ799vTJU2LSbDq/8CNdbnFX9E=";
+    hash = "sha256-WjLtdoX/VoYOV8owDrM3xaHnEHeXXPVJ+LFSiWzIRHQ=";
   };
 
   build-system = [
     pdm-backend
   ];
 
-  # pyproject.toml still says 0.12.1
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        'version = "0.12.1"' \
-        'version = "${finalAttrs.version}"'
-  '';
+  postPatch =
+    # pyproject.toml still says 0.12.1
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          'version = "0.12.1"' \
+          'version = "${finalAttrs.version}"'
+    ''
+    # Keep the Nix dependencies available to subprocesses as well as the source tree
+    + ''
+      substituteInPlace tests/test_reentrant_shutdown.py \
+        --replace-fail \
+          '"PYTHONPATH": str(Path(__file__).resolve().parents[1] / "src")' \
+          '"PYTHONPATH": os.pathsep.join([str(Path(__file__).resolve().parents[1] / "src"), os.environ.get("PYTHONPATH", "")])'
+    ''
+    # spawn_stdio_transport trims the environment, dropping Nix's PYTHONPATH
+    + ''
+      substituteInPlace tests/real_user/test_stdio_shutdown.py \
+        --replace-fail \
+          'import json' \
+          $'import json\nimport os' \
+        --replace-fail \
+          '        str(blocking),' \
+          $'        str(blocking),\n        env={"PYTHONPATH": os.environ.get("PYTHONPATH", "")},'
+    '';
 
   dependencies = [
     pydantic

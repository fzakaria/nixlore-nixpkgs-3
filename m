From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] mister-companion: 8.11.0 -> 8.13.0
Date: Mon, 21 Dec 2026 21:34:01 +0000
Message-ID: <605724.patch.67cf1320e29b@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/67cf1320e29bdef90b49672e88ec1b989857eafb
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Anime0t4ku/mister-companion/compare/v8.11.0...v8.13.0

Changelog: https://github.com/Anime0t4ku/mister-companion/releases/tag/v8.13.0
---
 pkgs/by-name/mi/mister-companion/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mister-companion/package.nix b/pkgs/by-name/mi/mister-companion/package.nix
index 213956b3800b..a30063cf92b2 100644
--- a/pkgs/by-name/mi/mister-companion/package.nix
+++ b/pkgs/by-name/mi/mister-companion/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mister-companion";
-  version = "8.11.0";
+  version = "8.13.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Anime0t4ku";
     repo = "mister-companion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LmRef8Y9I1RufO+uNXqQ23MjEGaff+2EVZs0f2eNLpU=";
+    hash = "sha256-U9SMEyKWtJ7Q4CNb5d4taMapSiUkvQN3Fe+EOXmutW4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/mister-companion";
@@ -104,8 +104,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
-  # Doesn't work
-  disabledTests = [ "test_private_repository_and_network_failure" ];
+  # stale upstream tests
+  disabledTests = [
+    "test_correct_target_and_version_relation"
+    "test_private_repository_and_network_failure"
+  ];
 
   dontWrapQtApps = true;
 

From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mister-companion: 8.13.0 -> 9.0.0
Date: Wed, 30 Dec 2026 23:19:21 +0000
Message-ID: <609610.patch.127fb8ce5d24@nixpkgs.nixlore.dev>
In-Reply-To: <609610@nixpkgs.nixlore.dev>
References: <609610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609610/commits/127fb8ce5d2432815d0cdede76c9b0966f5fcad5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Anime0t4ku/mister-companion/compare/v8.13.0...v9.0.0

Changelog: https://github.com/Anime0t4ku/mister-companion/releases/tag/v9.0.0
---
 pkgs/by-name/mi/mister-companion/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mister-companion/package.nix b/pkgs/by-name/mi/mister-companion/package.nix
index a30063cf92b2..ef2901bab666 100644
--- a/pkgs/by-name/mi/mister-companion/package.nix
+++ b/pkgs/by-name/mi/mister-companion/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mister-companion";
-  version = "8.13.0";
+  version = "9.0.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Anime0t4ku";
     repo = "mister-companion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U9SMEyKWtJ7Q4CNb5d4taMapSiUkvQN3Fe+EOXmutW4=";
+    hash = "sha256-TurTTqao8zX/MnAUr5+3Tn9f8S7nEk02jhyYTCDagbI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/mister-companion";
@@ -81,6 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     certifi
     cryptography
+    jsonschema
     paramiko
     pillow
     psutil

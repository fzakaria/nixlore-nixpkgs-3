From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.orbax-checkpoint: 0.12.11 -> 0.12.13
Date: Wed, 18 Nov 2026 14:23:46 +0000
Message-ID: <589937.patch.1bc5c24d1073@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/1bc5c24d10734f4aaeb30652a0a71b9fa8606ac0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118142346.lqdEv-ZVbsJHe2vvORw-pRZnQfHkDhbrTnWhgLJMiPY@z>

Diff: https://github.com/google/orbax/compare/v0.12.11...v0.12.13

Changelog: https://github.com/google/orbax/blob/v0.12.13/checkpoint/CHANGELOG.md

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/orbax-checkpoint/default.nix    | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index c4c822835277..bcd83fe37f1c 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -7,6 +7,7 @@
 
   # build-system
   flit-core_3,
+  grpcio-tools,
 
   # dependencies
   aiofiles,
@@ -43,19 +44,26 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.11";
+  version = "0.12.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xeTZKIen7rze0VjbhQs2oeKoi1QYleuMZZ7sH+LSfRE=";
+    hash = "sha256-r1L7DnW0HL3E3gx3V3kLlb/DgJ5bfmp4b6N8Z7QLg9g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
 
-  build-system = [ flit-core_3 ];
+  build-system = [
+    flit-core_3
+    grpcio-tools
+  ];
+
+  pythonRelaxBuildSystem = [
+    "grpcio-tools"
+  ];
 
   dependencies = [
     absl-py

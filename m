From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.notebook: 7.6.3 -> 7.7.0
Date: Fri, 01 Jan 2027 20:23:01 +0000
Message-ID: <610269.patch.a7e1184e8313@nixpkgs.nixlore.dev>
In-Reply-To: <610269@nixpkgs.nixlore.dev>
References: <610269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610269/commits/a7e1184e8313a097edb7b79dcd7ddd32fce805f8
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-6
---
 pkgs/development/python-modules/notebook/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 3f3c2a7000d9..212da002ffd1 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "notebook";
-  version = "7.6.3";
+  version = "7.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter";
     repo = "notebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-77OGrJWMpeM4M+rsJMmBcBDDIO1Xsk+/PHflfMQnkWM=";
+    hash = "sha256-mu/bU5hVRjVZfiuvsNiMOVr4ZICvrujOED1RBT5GzbE=";
   };
 
   postPatch = ''
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-6Ujcy5g7f+tqe8skHG9RznvsA7+kXocVQccMgQB60Xg=";
+    hash = "sha256-BHcYC8NO8X02icGka+5taBAvKQmHM3GL4CivheduUkU=";
   };
 
   build-system = [
@@ -66,6 +66,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    jupyter-builder
     jupyter-server
     jupyterlab
     jupyterlab-server

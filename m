From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] yx: modernize
Date: Mon, 21 Dec 2026 08:33:05 +0000
Message-ID: <605385.patch.c82d8cf04f47@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/c82d8cf04f47851015b60d375cb14c5dfa8ea759
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/yx/yx/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/yx/yx/package.nix b/pkgs/by-name/yx/yx/package.nix
index f5ffa5ce1cc4..d477820de6b0 100644
--- a/pkgs/by-name/yx/yx/package.nix
+++ b/pkgs/by-name/yx/yx/package.nix
@@ -4,17 +4,16 @@
   fetchFromGitLab,
   fetchpatch,
   libyaml,
-  testers,
-  yx,
+  versionCheckHook,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yx";
   version = "1.0.2";
 
   src = fetchFromGitLab {
     owner = "tomalok";
     repo = "yx";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-uuso+hsmdsB7VpIRKob8rfMaWvRMCBHvCFnYrHPC6iw=";
   };
 
@@ -33,16 +32,15 @@ stdenv.mkDerivation rec {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   buildInputs = [ libyaml ];
 
   doCheck = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = yx;
-    command = "${meta.mainProgram} -v";
-    version = "v${yx.version}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
 
   meta = {
     description = "YAML Data Extraction Tool";
@@ -52,4 +50,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ twz123 ];
     mainProgram = "yx";
   };
-}
+})

From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r: prefer R from PATH
Date: Tue, 04 Aug 2026 04:41:00 +0000
Message-ID: <549025.patch.60a618b537b8@nixpkgs.nixlore.dev>
In-Reply-To: <549025@nixpkgs.nixlore.dev>
References: <549025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549025/commits/60a618b537b858c6db98f95612c364f19cda4a0d
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5
Assisted-by: Codex:gpt-6.3-astra
---
 .../extensions/reditorsupport.r/default.nix   | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index 7ef6373ad2fb..db0e7add4c44 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -1,15 +1,28 @@
 {
   lib,
+  writeShellScript,
   vscode-utils,
   jq,
   moreutils,
   languageserver ? rPackages.languageserver,
-  R,
+  rWrapper,
   radian,
-
   rPackages,
 }:
 
+let
+  rWithLanguageServer = rWrapper.override { packages = [ languageserver ]; };
+  preferPath =
+    pkg: name:
+    writeShellScript "${name}-path-first" ''
+      if command -v ${lib.escapeShellArg name} > /dev/null 2>&1; then
+        exec ${lib.escapeShellArg name} "$@"
+      fi
+      exec ${lib.escapeShellArg (lib.getExe' pkg name)} "$@"
+    '';
+  rPathFirst = preferPath rWithLanguageServer "R";
+  radianPathFirst = preferPath radian "radian";
+in
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "r";
@@ -23,11 +36,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."r.rpath.mac".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rpath.linux".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rterm.mac".default = "${lib.getExe radian}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rterm.linux".default = "${lib.getExe radian}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.libPaths".default = [ "${languageserver}/library" ]' package.json | sponge package.json
+    jq '.contributes.configuration.properties."r.rpath.mac".default = "${rPathFirst}"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."r.rpath.linux".default = "${rPathFirst}"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."r.rterm.mac".default = "${radianPathFirst}"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."r.rterm.linux".default = "${radianPathFirst}"' package.json | sponge package.json
   '';
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r/changelog";

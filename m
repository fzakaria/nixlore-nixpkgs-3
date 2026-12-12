From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rea: split out agent skills
Date: Sat, 12 Dec 2026 20:05:25 +0000
Message-ID: <601512.patch.8d4382c717c4@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/8d4382c717c4a43903af64f9e4c9edde57188aa8
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 5bafbf65a338..56e0a501a06a 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -67,12 +67,27 @@ buildNpmPackage (finalAttrs: {
 
   postBuild = ''
     npm run artifacts:skills
+    node scripts/generate-skill-metadata.mjs --check
   '';
 
+  outputs = [
+    "out"
+    "skills"
+  ];
+
+  # A skills-only install is documentation and has no runtime closure.
+  outputChecks.skills.allowedReferences = [ ];
+
   postInstall = ''
     packageRoot="$out/lib/node_modules/rea-agents"
 
     rm -rf "$packageRoot/node_modules/frida"
+
+    mkdir -p "$skills/share/skills/rea"
+    mv "$packageRoot/skills/reverse-engineer-anything" "$skills/share/skills/rea/"
+    rmdir "$packageRoot/skills"
+    ln -s "$skills/share/skills/rea" "$packageRoot/skills"
+    install -Dm644 LICENSE "$skills/share/licenses/rea/LICENSE"
   ''
   + lib.optionalString (buildPlatform != hostPlatform) ''
     # The npm setup hook patches dependency scripts to use the build-time Node.
@@ -136,6 +151,7 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "rea";
+    outputsToInstall = [ "out" ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # EVMole and other locked WASM assets.

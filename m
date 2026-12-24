From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] rea: install agent skills with installAgentSkills
Date: Thu, 24 Dec 2026 07:07:20 +0000
Message-ID: <606803.patch.03eae91ee3a5@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803/commits/03eae91ee3a5f7b50f92db5e9790d3f8a181daea
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 5bafbf65a338..0d02451ba106 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -4,6 +4,7 @@
   buildNpmPackage,
   callPackage,
   fetchFromGitHub,
+  installAgentSkills,
   nix-update-script,
   nodejs,
   procps,
@@ -67,12 +68,24 @@ buildNpmPackage (finalAttrs: {
 
   postBuild = ''
     npm run artifacts:skills
+    node scripts/generate-skill-metadata.mjs --check
   '';
 
+  nativeBuildInputs = [ installAgentSkills ];
+
+  # Install only the generated release skill.
+  dontInstallAgentSkills = true;
+
   postInstall = ''
     packageRoot="$out/lib/node_modules/rea-agents"
 
     rm -rf "$packageRoot/node_modules/frida"
+
+    installSkill "$packageRoot/skills/reverse-engineer-anything"
+    rm -r "$packageRoot/skills/reverse-engineer-anything"
+    rmdir "$packageRoot/skills"
+    ln -s ../../../share/skills/rea "$packageRoot/skills"
+    install -Dm644 LICENSE "$out/share/licenses/rea/LICENSE"
   ''
   + lib.optionalString (buildPlatform != hostPlatform) ''
     # The npm setup hook patches dependency scripts to use the build-time Node.

From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-acp: 2.9.0 -> 2.17.0
Date: Fri, 18 Dec 2026 06:59:31 +0000
Message-ID: <604082.patch.b3132fe423f3@nixpkgs.nixlore.dev>
In-Reply-To: <604082@nixpkgs.nixlore.dev>
References: <604082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604082/commits/b3132fe423f311a23e430442ed63d917accaf759
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218065931.ym7JY8Z6ZnA-B3FOo2b3vdb1H_GfE-2_7wDJvFl8FCY@z>

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/co/codex-acp/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 6467106e0a3e..56192d8a3908 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildNpmPackage,
+  cacert,
   codex,
   fetchFromGitHub,
+  gitMinimal,
   jq,
   makeBinaryWrapper,
   nix-update-script,
@@ -14,16 +16,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "codex-acp";
-  version = "2.9.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "codex-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NckS6O9VCWcPnUfyaAwbH+M9PB1nFTIV9QUez91XXEo=";
+    hash = "sha256-KHQdHLuSb3QPAoqiUr4t+aT2TBh148GaTBfU/ml3nfo=";
   };
 
-  npmDepsHash = "sha256-zfBG6JMb1bv+bGr/FilhbJaeTNXww5DVIsq9baFLLBI=";
+  npmDepsHash = "sha256-yJReB9Zqe77sAs6IrrjKAZJeM8n6X+rSx+RhXvHvcyU=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -40,6 +42,10 @@ buildNpmPackage (finalAttrs: {
   # Codex's managed preferences sync fails for Darwin build users with /var/empty homes.
   # https://github.com/openai/codex/issues/50072
   doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+  ];
 
   checkPhase = ''
     runHook preCheck

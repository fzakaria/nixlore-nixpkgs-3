From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-acp: 2.9.0 -> 2.16.1
Date: Fri, 18 Dec 2026 06:59:31 +0000
Message-ID: <604082.patch.b7bf84b3c7c5@nixpkgs.nixlore.dev>
In-Reply-To: <604082@nixpkgs.nixlore.dev>
References: <604082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604082/commits/b7bf84b3c7c559e25be82c7df3e2a71c4895a425
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/co/codex-acp/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 6467106e0a3e..a503aaf7d91e 100644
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
+  version = "2.16.1";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "codex-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NckS6O9VCWcPnUfyaAwbH+M9PB1nFTIV9QUez91XXEo=";
+    hash = "sha256-IOLXnXv6hpwXykY0aVdMEUZykaMUgTKtkP0+Md58wxY=";
   };
 
-  npmDepsHash = "sha256-zfBG6JMb1bv+bGr/FilhbJaeTNXww5DVIsq9baFLLBI=";
+  npmDepsHash = "sha256-peBRlTNhDgoioSaTMyTkpOpI1pEvKRgSLjpYg4Z4upI=";
 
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

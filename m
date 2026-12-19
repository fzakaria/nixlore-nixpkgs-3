From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/54] home-assistant-custom-lovelace-modules.kiosk-mode: 16.0.0 -> 16.1.0
Date: Sat, 19 Dec 2026 22:24:18 +0000
Message-ID: <604828.patch.1bf1631c60ce@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/1bf1631c60cec61e4b530c283465b87830dda8b0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222418.lO-bbH4GU_MZoPqyqDVt6XZ51f_B-YtQdjh7CFIfshc@z>

Diff: https://github.com/nemesisre/kiosk-mode/compare/v16.0.0...v16.1.0
---
 .../custom-lovelace-modules/kiosk-mode/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
index d3b3c29a61d0..2aa7b6740c6a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
@@ -12,20 +12,20 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kiosk-mode";
-  version = "16.0.0";
+  version = "16.1.0";
 
   src = fetchFromGitHub {
     owner = "nemesisre";
     repo = "kiosk-mode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s+P1WL/tPZY6+I04NNV37VPhOVBrlS+QN+eRXbbXkFc=";
+    hash = "sha256-vqnP5Ts1Ya+dsElXG9urSI9El1B1SDzA7YfgcSvtqhY=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-t/p33sHSC6Fe7wF7PDipuucjCQzfLUDHGsWa9NJ42C8=";
+    hash = "sha256-GrpPz1yLHk6P8yGIZ9MglPhC/kQfyUsyQ/6wzy6kyog=";
   };
 
   nativeBuildInputs = [

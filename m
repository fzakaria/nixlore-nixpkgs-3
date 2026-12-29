From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.75.2 -> 1.0.0
Date: Tue, 29 Dec 2026 20:36:29 +0000
Message-ID: <609099.patch.3de3a7d7a565@nixpkgs.nixlore.dev>
In-Reply-To: <609099@nixpkgs.nixlore.dev>
References: <609099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609099/commits/3de3a7d7a56557d1b3e5e0b53ecc460ef551cb45
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/te/terminal-space-program/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 0b6687c1ab09..4185cc2674ac 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.75.2";
+  version = "1.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fEATKIM65qYSR7ODNd6eq5kY8ZH3ADWXSyLbkGTXdcE=";
+    hash = "sha256-/LoI8slLngLVCPJoKMM6R/GFsgU/9FNB3CZ7IoZAAI0=";
   };
 
-  vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
+  vendorHash = "sha256-qqywFQG/qkgIdnTnMpA5efdlnJjzzKsW5C5cOzMiTdw=";
 
   ldflags = [
     "-X github.com/jasonfen/terminal-space-program/internal/version.Version=${finalAttrs.version}"
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
     description = "Terminal-native orbital-mechanics rocket simulator";
     homepage = "https://terminalspaceprogram.com";
     changelog = "https://github.com/jasonfen/terminal-space-program/blob/main/docs/version-history.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.agpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       tomasrivera

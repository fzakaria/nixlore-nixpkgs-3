From: "James Beddek" <telans@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] shoko-webui: fix update script
Date: Tue, 29 Dec 2026 11:50:17 +0000
Message-ID: <608900.patch.8ba4c7bd6291@nixpkgs.nixlore.dev>
In-Reply-To: <608900@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900/commits/8ba4c7bd6291844a1bc7828eef462b7f6d099d79
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/sh/shoko-webui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
index df0f653cdc03..8b8469b0b867 100644
--- a/pkgs/by-name/sh/shoko-webui/package.nix
+++ b/pkgs/by-name/sh/shoko-webui/package.nix
@@ -53,10 +53,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateSript = nix-update-script {
+  passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      ''v([0-9]+\.[0-9]+\.[0-9]+).*''
+      ''v([0-9]+\.[0-9]+\.[0-9]+)$''
     ];
   };
 

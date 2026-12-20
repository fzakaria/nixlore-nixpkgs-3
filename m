From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] source2viewer-cli: add darwin support
Date: Sun, 20 Dec 2026 07:29:25 +0000
Message-ID: <604962.patch.b972b3163c31@nixpkgs.nixlore.dev>
In-Reply-To: <604962@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962/commits/b972b3163c3101f466468e41530c963f262fcf68
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/source2viewer-cli/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index 713ca2dd590c..ec25bdd14a3e 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -3,7 +3,6 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -44,7 +43,7 @@ buildDotnetModule (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     license = lib.licenses.mit;
     mainProgram = "Source2Viewer-CLI";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cr0n ];
   };
 })

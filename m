From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] source2viewer-cli: add darwin support
Date: Sun, 20 Dec 2026 07:29:26 +0000
Message-ID: <604962.patch.bb1a10a96324@nixpkgs.nixlore.dev>
In-Reply-To: <604962@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962/commits/bb1a10a96324811112131fabe1877e11935172d6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/source2viewer-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index 78c44ce45ee2..ec25bdd14a3e 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -43,7 +43,7 @@ buildDotnetModule (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     license = lib.licenses.mit;
     mainProgram = "Source2Viewer-CLI";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cr0n ];
   };
 })

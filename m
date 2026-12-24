From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] qui: clean up meta
Date: Thu, 24 Dec 2026 09:41:06 +0000
Message-ID: <606832.patch.e6a920b38725@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e6a920b387254f9e15ea6e052531ebf3e05abe4e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094106.5ZFwVCTLN4641ov_nhvlrvZqPDdbdOkGaE1P_8Ia5Sw@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 9d13a599ba4958fd1a3eb6151a27a0218b3a228a)
---
 pkgs/by-name/qu/qui/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index d4ce80d2faaa..9a75ac104cff 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -102,16 +102,17 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    description = "Modern alternative webUI for qBittorrent, with multi-instance support";
+    description = "qBittorrent web UI for multiple instances, with workflow automation and cross-seeding";
     license = lib.licenses.gpl2Plus;
-    homepage = "https://github.com/autobrr/qui";
-    changelog = "https://github.com/autobrr/qui/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    homepage = "https://getqui.com";
+    changelog = "https://github.com/autobrr/qui/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       pta2002
       AAAAAASomeThingsFailToEvaluate
       connor-grady
     ];
     mainProgram = "qui";
-    platforms = lib.platforms.unix;
+    platforms = with lib.platforms; darwin ++ freebsd ++ linux;
   };
 })

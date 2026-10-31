From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tang: fix update script
Date: Sat, 31 Oct 2026 10:21:08 +0000
Message-ID: <581328.patch.1ce83525b150@nixpkgs.nixlore.dev>
In-Reply-To: <581328@nixpkgs.nixlore.dev>
References: <581328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581328/commits/1ce83525b1502c2f429df7febf5d1792d2adcdd2
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index bfd11cdd7b74..0e6b9c76cb6c 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -70,13 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
         version = "tangd ${finalAttrs.version}";
       };
     };
-    updateScript = gitUpdater { };
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
     description = "Server for binding data to network presence";
     homepage = "https://github.com/latchset/tang";
-    changelog = "https://github.com/latchset/tang/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/latchset/tang/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.gpl3Plus;
     mainProgram = "tangd";

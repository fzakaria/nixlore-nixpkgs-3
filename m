From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] tang: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:12 +0000
Message-ID: <608806.patch.15e53bc8c14e@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/15e53bc8c14ef050a9cb299353a10497e5d4e361
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ta/tang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index 6b7980be892a..1612c1aaa454 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/latchset/tang/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.gpl3Plus;
-    mainProgram = "tangd";
+    mainProgram = "tang-show-keys";
   };
 })

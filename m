From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/88] hackernews-tui: change meta.mainProgram
Date: Sun, 04 Oct 2026 18:44:22 +0000
Message-ID: <570239.patch.f7a80ed7fec3@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/f7a80ed7fec39d0d709d3df7191e013f3826fe88
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/608421
---
 pkgs/by-name/ha/hackernews-tui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hackernews-tui/package.nix b/pkgs/by-name/ha/hackernews-tui/package.nix
index 2ea3d0a12463..016dd6a234cb 100644
--- a/pkgs/by-name/ha/hackernews-tui/package.nix
+++ b/pkgs/by-name/ha/hackernews-tui/package.nix
@@ -24,6 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/aome510/hackernews-TUI/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ paepcke ];
-    mainProgram = "hackernews-tui";
+    mainProgram = "hackernews_tui";
   };
 })

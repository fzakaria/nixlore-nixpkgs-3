From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zoom: enable on darwin
Date: Mon, 14 Dec 2026 16:55:22 +0000
Message-ID: <602395.patch.c601d99491be@nixpkgs.nixlore.dev>
In-Reply-To: <602395@nixpkgs.nixlore.dev>
References: <602395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602395/commits/c601d99491be1cf9acb8d26a8f479d9645c2c8d5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/zo/zoom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 221e23e98bd0..21031b72c9ee 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
       the database market finally brought them low.
     '';
     license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "zoom";
     maintainers = with lib.maintainers; [ iedame ];
   };

From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ragelDev: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:22 +0000
Message-ID: <596451.patch.f80c0d4a6fdb@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/f80c0d4a6fdb752e318c7de9a454e70b738b5fc2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/tools/parsing/ragel/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index a07a40097b9d..d3760761fe72 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -14,7 +14,6 @@ let
     {
       version,
       sha256,
-      broken ? false,
       license,
     }:
     stdenv.mkDerivation rec {
@@ -48,7 +47,7 @@ let
         homepage = "https://www.colm.net/open-source/ragel/";
         description = "State machine compiler";
         mainProgram = "ragel";
-        inherit broken license;
+        inherit license;
         platforms = lib.platforms.unix;
         maintainers = with lib.maintainers; [ pSub ];
       };
@@ -67,6 +66,5 @@ in
     version = "7.0.0.12";
     sha256 = "0x3si355lv6q051lgpg8bpclpiq5brpri5lv3p8kk2qhzfbyz69r";
     license = lib.licenses.mit;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }

From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zmap: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:20 +0000
Message-ID: <596451.patch.2855f95af0cb@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/2855f95af0cb75512fcb301a31a40b946e42e59c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/zm/zmap/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zm/zmap/package.nix b/pkgs/by-name/zm/zmap/package.nix
index bba2dc310d7a..f9c0de51bd1b 100644
--- a/pkgs/by-name/zm/zmap/package.nix
+++ b/pkgs/by-name/zm/zmap/package.nix
@@ -55,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast single packet network scanner designed for Internet-wide network surveys";
     maintainers = with lib.maintainers; [ ma27 ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

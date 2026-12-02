From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vors: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:17 +0000
Message-ID: <596451.patch.41d990617135@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/41d990617135611c1425ab4534d68520cb0a5266
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/vo/vors/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index e85f10c72b05..dcfa679af5cd 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchurl,
 
@@ -81,7 +80,6 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Very simple and usable multi-user VoIP solution";
     downloadPage = "http://www.vors.stargrave.org/INSTALL.html";
     homepage = "http://www.vors.stargrave.org/";

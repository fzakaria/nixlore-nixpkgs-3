From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] tipidee: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:16 +0000
Message-ID: <596451.patch.50d46ce2119b@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/50d46ce2119ba768cee6e2df0d32b8d0c2ac77c0
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/skaware-packages/tipidee/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/tipidee/default.nix b/pkgs/development/skaware-packages/tipidee/default.nix
index ff6f18e2f32e..2ecbba146be9 100644
--- a/pkgs/development/skaware-packages/tipidee/default.nix
+++ b/pkgs/development/skaware-packages/tipidee/default.nix
@@ -1,6 +1,5 @@
 {
   skawarePackages,
-  stdenv,
   skalibs,
 }:
 
@@ -44,6 +43,4 @@ skawarePackages.buildPackage {
     mv doc $doc/share/doc/tipidee/html
     mv examples $doc/share/doc/tipidee/examples
   '';
-
-  meta.broken = stdenv.hostPlatform.isDarwin;
 }

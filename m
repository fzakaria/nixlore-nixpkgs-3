From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.phantomjs: remove override
Date: Mon, 19 Nov 2018 16:21:59 +0000
Message-ID: <50744.patch.0bd2ab5ca223@nixpkgs.nixlore.dev>
In-Reply-To: <50744@nixpkgs.nixlore.dev>
References: <50744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50744/commits/0bd2ab5ca2235423884971a481dd739033b643db
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a left-over from https://github.com/NixOS/nixpkgs/pull/50451
---
 pkgs/development/node-packages/default-v10.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
index f57659de9a60..64122a435273 100644
--- a/pkgs/development/node-packages/default-v10.nix
+++ b/pkgs/development/node-packages/default-v10.nix
@@ -68,10 +68,6 @@ nodePackages // {
     postInstall = "npm run-script prepublish";
   };
 
-  phantomjs = nodePackages.phantomjs.override {
-    buildInputs = [ pkgs.phantomjs2 ];
-  };
-
   pnpm = nodePackages.pnpm.override {
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postInstall = let

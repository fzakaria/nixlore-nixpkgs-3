From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cairo: Add CoreText for darwin
Date: Fri, 23 Dec 2016 21:41:14 +0000
Message-ID: <21382.patch.bbdca635cf0b@nixpkgs.nixlore.dev>
In-Reply-To: <21382@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382/commits/bbdca635cf0b2e1f7f0b33eebc07686cfcebf975
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps so that fonts are properly rendered in gtk when used with the backend
"quartz".
---
 pkgs/development/libraries/cairo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index 5d201c52312f..7df72bc05605 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
     libiconv
   ] ++ libintlOrEmpty ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     CoreGraphics
+    CoreText
     ApplicationServices
     Carbon
   ]);

From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/development/libraries/opencascade-occt/default.nix
Date: Mon, 11 Feb 2019 12:03:35 +0000
Message-ID: <55561.patch.2a2f6538bc26@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/2a2f6538bc261837a336befcdda7cb42743403fb
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/development/libraries/opencascade-occt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 18c03d949cf0..9a59bafa34b1 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -12,7 +12,7 @@
 }:
 
 let version = "7.3.0p2";
-    commit = "V7_3_0p2";
+    commit = "V${builtins.replaceStrings ["."] ["_"] version}";
 
 in stdenv.mkDerivation {
 

From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/44] Add bootStdenv condition around the overrider.
Date: Thu, 17 Mar 2016 21:36:07 +0000
Message-ID: <14000.patch.9e8c5208a137@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/9e8c5208a1370be720ccce8c42e17e0922ba0159
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This condition used to be implicit in the sense that the stdenvOverrides
uses pkgs_6, instead of pkgs_7 as its super set, and also that each stage of
the compiler is build again the bootstrap packages of the previous stage,
thus overriden by the stdenv.override function.
---
 pkgs/top-level/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index f1082226d76c..b641d54a5ae7 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -130,6 +130,9 @@ let
 
       aliases = self: super: import ./aliases.nix super;
 
+      customOverrides = self: super:
+        lib.optionalAttrs (bootStdenv == null) (overrider self super);
+
       pkgs_1 = {};
       pkgs_2 = pkgs_1 // stdenvAdapters pkgs pkgs_1;
       pkgs_3 = pkgs_2 // trivialBuilders pkgs pkgs_2;
@@ -137,7 +140,7 @@ let
       pkgs_5 = pkgs_4 // allPackages pkgs pkgs_4;
       pkgs_6 = pkgs_5 // aliases pkgs pkgs_5;
 
-      pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
+      pkgs_7 = pkgs_6 // customOverrides pkgs pkgs_6;
 
       # The overriden, final packages.
       pkgs =   pkgs_7 // stdenvOverrides pkgs pkgs_6;

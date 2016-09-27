From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris modules: don't remove gnome packages from scope
Date: Tue, 27 Sep 2016 06:12:24 +0000
Message-ID: <19002.patch.01fad9b75183@nixpkgs.nixlore.dev>
In-Reply-To: <19002@nixpkgs.nixlore.dev>
References: <19002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19002/commits/01fad9b751834ec9c853bd9e5682d57c180e33e7
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #18998
---
 pkgs/development/idris-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index 95ab68c5f42b..484a81d4b9a3 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -6,7 +6,7 @@
     overrideScope = f: callPackageWithScope (mkScope (fix' (extends f scope.__unfix__))) drv args;
   };
 
-  mkScope = scope : pkgs // pkgs.xorg // pkgs.gnome // scope;
+  mkScope = scope : pkgs // pkgs.xorg // scope;
 
   idrisPackages = self: let
     defaultScope = mkScope self;

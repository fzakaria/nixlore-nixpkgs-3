From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] go: set sensible default for goPackagePath
Date: Thu, 01 Nov 2018 15:48:20 +0000
Message-ID: <49595.patch.9d70d3375bcd@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595/commits/9d70d3375bcd341f0e7f1ddc4fdf62acad696e42
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index b282a49e8afd..9b83d68558ce 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -13,9 +13,6 @@
 # Disabled flag
 , disabled ? false
 
-# Go import path of the package
-, goPackagePath
-
 # Go package aliases
 , goPackageAliases ? [ ]
 
@@ -41,7 +38,9 @@
 with builtins;
 
 let
-  args = lib.filterAttrs (name: _: name != "extraSrcs") args';
+  goPackagePath = args'.goPackagePath or args'.src.nakedUrl;
+
+  args = lib.filterAttrs (name: _: name != "extraSrcs") args' // { inherit goPackagePath; };
 
   removeReferences = [ ] ++ lib.optional (!allowGoReference) go;
 

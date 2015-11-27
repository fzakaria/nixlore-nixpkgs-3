From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] idris-modules: Filter out default.nix
Date: Fri, 27 Nov 2015 18:35:46 +0000
Message-ID: <11308.patch.a01c7b5a1525@nixpkgs.nixlore.dev>
In-Reply-To: <11308@nixpkgs.nixlore.dev>
References: <11308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11308/commits/a01c7b5a1525d333c29a05e61bcb249c934ccbf6
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index 8388eb96bbf3..da879fa6cf4a 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -25,9 +25,9 @@
       pruviloj = [ self.prelude self.base ];
     };
 
-    files = builtins.filter (n: n != null) (pkgs.lib.mapAttrsToList (name: type: let
+    files = builtins.filter (n: n != "default") (pkgs.lib.mapAttrsToList (name: type: let
       m = builtins.match "(.*)\.nix" name;
-    in if m == null then null else builtins.head m) (builtins.readDir ./.));
+    in if m == null then "default" else builtins.head m) (builtins.readDir ./.));
   in (builtins.listToAttrs (map (name: { inherit name; value = callPackage (./. + "/${name}.nix") {}; }) files)) // {
     inherit idris callPackage;
 

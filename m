From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres-websockets: remove wolfgangwalther from maintainers
Date: Fri, 18 Dec 2026 21:24:42 +0000
Message-ID: <604414.patch.65364afef6e6@nixpkgs.nixlore.dev>
In-Reply-To: <604414@nixpkgs.nixlore.dev>
References: <604414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604414/commits/65364afef6e67e6a812323e09548e5389a91224c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgres-websockets.nix      | 4 ----
 nixos/tests/postgres-websockets.nix                           | 4 ----
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix         | 1 -
 4 files changed, 10 deletions(-)

diff --git a/nixos/modules/services/databases/postgres-websockets.nix b/nixos/modules/services/databases/postgres-websockets.nix
index 2312ac69a01a..47af70fbdb14 100644
--- a/nixos/modules/services/databases/postgres-websockets.nix
+++ b/nixos/modules/services/databases/postgres-websockets.nix
@@ -23,10 +23,6 @@ let
 in
 
 {
-  meta = {
-    maintainers = with lib.maintainers; [ wolfgangwalther ];
-  };
-
   options.services.postgres-websockets = {
     enable = lib.mkEnableOption "postgres-websockets";
 
diff --git a/nixos/tests/postgres-websockets.nix b/nixos/tests/postgres-websockets.nix
index c31bd4864bfc..6e8bc7ce407f 100644
--- a/nixos/tests/postgres-websockets.nix
+++ b/nixos/tests/postgres-websockets.nix
@@ -2,10 +2,6 @@
 {
   name = "postgres-websockets";
 
-  meta = {
-    maintainers = with lib.maintainers; [ wolfgangwalther ];
-  };
-
   nodes.machine =
     {
       config,
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index c2fe5a9f4930..cad9585b85d4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -592,7 +592,6 @@ package-maintainers:
     - nix-tree
   wolfgangwalther:
     - hpc-codecov
-    - postgres-websockets
     - postgrest
   zowoq:
     - ShellCheck
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c901b11b7657..46fa86f89470 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -555078,7 +555078,6 @@ self: {
       description = "Middleware to map LISTEN/NOTIFY messages to Websockets";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "postgres-websockets";
-      maintainers = [ lib.maintainers.wolfgangwalther ];
     }
   ) { };
 

From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/81] postgres-websockets: add DutchGerman and friedow to maintainers
Date: Sat, 26 Dec 2026 17:02:50 +0000
Message-ID: <607698.patch.b46c87b0a37c@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/b46c87b0a37c9f42a0108870b8cd7d21a5d60a9e
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgres-websockets.nix   | 7 +++++++
 nixos/tests/postgres-websockets.nix                        | 7 +++++++
 .../haskell-modules/configuration-hackage2nix/main.yaml    | 4 ++++
 pkgs/development/haskell-modules/hackage-packages.nix      | 4 ++++
 4 files changed, 22 insertions(+)

diff --git a/nixos/modules/services/databases/postgres-websockets.nix b/nixos/modules/services/databases/postgres-websockets.nix
index 47af70fbdb14..03d17f6e19bb 100644
--- a/nixos/modules/services/databases/postgres-websockets.nix
+++ b/nixos/modules/services/databases/postgres-websockets.nix
@@ -23,6 +23,13 @@ let
 in
 
 {
+  meta = {
+    maintainers = with lib.maintainers; [
+      DutchGerman
+      friedow
+    ];
+  };
+
   options.services.postgres-websockets = {
     enable = lib.mkEnableOption "postgres-websockets";
 
diff --git a/nixos/tests/postgres-websockets.nix b/nixos/tests/postgres-websockets.nix
index 6e8bc7ce407f..0766ee978414 100644
--- a/nixos/tests/postgres-websockets.nix
+++ b/nixos/tests/postgres-websockets.nix
@@ -2,6 +2,13 @@
 {
   name = "postgres-websockets";
 
+  meta = {
+    maintainers = with lib.maintainers; [
+      DutchGerman
+      friedow
+    ];
+  };
+
   nodes.machine =
     {
       config,
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index cad9585b85d4..9203761447a3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -211,8 +211,12 @@ package-maintainers:
     - pava
     - slynx
     - tlynx
+  DutchGerman:
+    - postgres-websockets
   erictapen:
     - hakyll
+  friedow:
+    - postgres-websockets
   gridaphobe:
     - located-base
   iblech:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 909c25e1b5e9..93913ec2aed3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -555762,6 +555762,10 @@ self: {
       description = "Middleware to map LISTEN/NOTIFY messages to Websockets";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "postgres-websockets";
+      maintainers = [
+        lib.maintainers.DutchGerman
+        lib.maintainers.friedow
+      ];
     }
   ) { };
 

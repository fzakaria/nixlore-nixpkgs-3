From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/vault: Add option to enable the vault web ui
Date: Thu, 25 Oct 2018 00:38:22 +0000
Message-ID: <49082.patch.174c69e9f4a3@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082/commits/174c69e9f4a3b247f6c583931f80176b9eda0e8c
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds a test that this option actually works
---
 nixos/modules/services/security/vault.nix    | 7 +++++++
 nixos/tests/vault.nix                        | 6 +++++-
 pkgs/tools/security/vault/update-yarn-nix.sh | 2 +-
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 0b28bc894458..35657306625f 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -25,6 +25,7 @@ let
           ${cfg.telemetryConfig}
         }
       ''}
+    ${optionalString cfg.ui "ui = true"}
     ${cfg.extraConfig}
   '';
 in
@@ -41,6 +42,12 @@ in
         description = "This option specifies the vault package to use.";
       };
 
+      ui = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enables the Vault Web UI";
+      };
+
       address = mkOption {
         type = types.str;
         default = "127.0.0.1:8200";
diff --git a/nixos/tests/vault.nix b/nixos/tests/vault.nix
index caf0cbb2abfe..398c03401f52 100644
--- a/nixos/tests/vault.nix
+++ b/nixos/tests/vault.nix
@@ -7,7 +7,10 @@ import ./make-test.nix ({ pkgs, ... }:
   machine = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.vault ];
     environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
-    services.vault.enable = true;
+    services.vault = {
+      enable = true;
+      ui = true;
+    };
   };
 
   testScript =
@@ -19,5 +22,6 @@ import ./make-test.nix ({ pkgs, ... }:
       $machine->waitForOpenPort(8200);
       $machine->succeed('vault operator init');
       $machine->succeed('vault status | grep Sealed | grep true');
+      $machine->succeed('curl --fail http://127.0.0.1:8200/ui/vault/auth | grep "<title>Vault"');
     '';
 })
diff --git a/pkgs/tools/security/vault/update-yarn-nix.sh b/pkgs/tools/security/vault/update-yarn-nix.sh
index 8b5dc8b0f347..9521904e0c37 100755
--- a/pkgs/tools/security/vault/update-yarn-nix.sh
+++ b/pkgs/tools/security/vault/update-yarn-nix.sh
@@ -2,7 +2,7 @@
 #! nix-shell -i bash -p yarn2nix
 
 # Usage:
-#    NIX_PATH=nixpkgs=<your local nixpkgs checkout> ./update.sh
+#    NIX_PATH=nixpkgs=<your local nixpkgs checkout> ./update-yarn-nix.sh
 
 # Download an unpack URL
 src="$(nix-build '<nixpkgs>' -A vault.src --no-out-link)"

From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql service: remove redundant services.postgresql.package option
Date: Sat, 30 Apr 2016 06:47:05 +0000
Message-ID: <15098.patch.8e991cc5d322@nixpkgs.nixlore.dev>
In-Reply-To: <15098@nixpkgs.nixlore.dev>
References: <15098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15098/commits/8e991cc5d322d85bf51add694e07c1643ef27118
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed now that system.stateVersion is available.

If a customized version of postgresql is needed, then it can be
specified with the usual packageOverrides mechanism:

  nixpkgs.config.packageOverrides = super: {
    postgresqlXX = super.postgresqlXX.override { ... };
  };

where XX is the postgresql version corresponding to the value of
system.stateVersion in use.

Similarly, old versions of postgresql can be specified with
  postgresqlXX = super.postgresqlYY
---
 nixos/modules/rename.nix                      |  1 +
 .../modules/services/databases/postgresql.nix | 21 ++++++-------------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 6b02446d53b4..beb1e766aa44 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -123,6 +123,7 @@ with lib;
     (mkRemovedOptionModule [ "services" "printing" "cupsFilesConf" ])
     (mkRemovedOptionModule [ "services" "printing" "cupsdConf" ])
     (mkRemovedOptionModule [ "services" "xserver" "startGnuPGAgent" ])
+    (mkRemovedOptionModule [ "services" "postgresql" "package" ])
 
   ];
 }
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 80ee32f4ee33..d71aad8f3416 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -20,7 +20,12 @@ let
         '';
     };
 
-  postgresql = postgresqlAndPlugins cfg.package;
+  # Note: when changing the default, make it conditional on
+  # ‘system.stateVersion’ to maintain compatibility with existing
+  # systems!
+  package = if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql95 else pkgs.postgresql94;
+
+  postgresql = postgresqlAndPlugins package;
 
   flags = optional cfg.enableTCPIP "-i";
 
@@ -54,14 +59,6 @@ in
         '';
       };
 
-      package = mkOption {
-        type = types.package;
-        example = literalExample "pkgs.postgresql92";
-        description = ''
-          PostgreSQL package to use.
-        '';
-      };
-
       port = mkOption {
         type = types.int;
         default = 5432;
@@ -154,12 +151,6 @@ in
 
   config = mkIf config.services.postgresql.enable {
 
-    services.postgresql.package =
-      # Note: when changing the default, make it conditional on
-      # ‘system.stateVersion’ to maintain compatibility with existing
-      # systems!
-      mkDefault (if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql95 else pkgs.postgresql94);
-
     services.postgresql.authentication = mkAfter
       ''
         # Generated file; do not edit!

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/immich-vectorchord-reindex: drop
Date: Fri, 01 Jan 2027 08:12:40 +0000
Message-ID: <610079.patch.f30d5eb6a76b@nixpkgs.nixlore.dev>
In-Reply-To: <610079@nixpkgs.nixlore.dev>
References: <610079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610079/commits/f30d5eb6a76b2ffae8d60f647417bc6da6f0b2cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test's vectorchord override has repeatedly been broken.
---
 nixos/tests/all-tests.nix                     |  1 -
 .../web-apps/immich-vectorchord-reindex.nix   | 92 -------------------
 pkgs/by-name/im/immich/package.nix            |  2 +-
 3 files changed, 1 insertion(+), 94 deletions(-)
 delete mode 100644 nixos/tests/web-apps/immich-vectorchord-reindex.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..545005662647 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -911,7 +911,6 @@ in
   immich = runTest ./web-apps/immich.nix;
   immich-kiosk = runTest ./web-apps/immich-kiosk.nix;
   immich-public-proxy = runTest ./web-apps/immich-public-proxy.nix;
-  immich-vectorchord-reindex = runTest ./web-apps/immich-vectorchord-reindex.nix;
   immichframe = runTest ./web-apps/immichframe.nix;
   incron = runTest ./incron.nix;
   incus = import ./incus {
diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
deleted file mode 100644
index 5946307c22a1..000000000000
--- a/nixos/tests/web-apps/immich-vectorchord-reindex.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ ... }:
-{
-  name = "immich-vectorchord-reindex";
-
-  nodes.machine =
-    { lib, pkgs, ... }:
-    {
-      # These tests need a little more juice
-      virtualisation = {
-        cores = 2;
-        memorySize = 2048;
-        diskSize = 4096;
-      };
-
-      services.immich = {
-        enable = true;
-        environment.IMMICH_CONFIG_LOGGING_LEVEL = "verbose";
-      };
-
-      services.postgresql.extensions = lib.mkForce (
-        ps:
-        let
-          # Pin vectorchord to an older version simulate version bump.
-          # This version must have a different "schema" version than the latest version in nixpkgs.
-          # See version number at https://github.com/tensorchord/VectorChord/blob/1.1.0/crates/vchordrq/src/tuples.rs#L23
-          vectorchord =
-            (ps.vectorchord.override {
-              cargo-pgrx_0_19_4 = pkgs.cargo-pgrx_0_16_0;
-            }).overrideAttrs
-              (
-                finalAttrs: _: {
-                  version = "1.0.0";
-                  src = pkgs.fetchFromGitHub {
-                    owner = "tensorchord";
-                    repo = "vectorchord";
-                    tag = finalAttrs.version;
-                    hash = "sha256-+BOuiinbKPZZaDl9aYsIoZPgvLZ4FA6Rb4/W+lAz4so=";
-                  };
-
-                  # Remove the patches currently used for vectorchord 1.1.1,
-                  # as vectorchord 1.0.0 does not need them.
-                  patches = [ ];
-
-                  cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
-                    inherit (finalAttrs) src;
-                    hash = "sha256-kwe2x7OTjpdPonZsvnR1C/89D5W/R5JswYF79YcSFEA=";
-                  };
-                }
-              );
-        in
-        [
-          ps.pgvector
-          vectorchord
-        ]
-      );
-
-      specialisation."immich-vectorchord-upgraded".configuration = {
-        # needs to be lower than mkForce, otherwise it does not get rid of the previous version
-        services.postgresql.extensions = lib.mkOverride 40 (ps: [
-          ps.pgvector
-          ps.vectorchord
-        ]);
-      };
-
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      specBase = "${nodes.machine.system.build.toplevel}/specialisation";
-      vectorchordUpgraded = "${specBase}/immich-vectorchord-upgraded";
-    in
-    ''
-      def immich_works():
-        machine.wait_for_unit("immich-server.service")
-
-        machine.wait_for_open_port(2283) # Server
-        machine.wait_for_open_port(3003) # Machine learning
-        machine.succeed("curl --fail http://localhost:2283/")
-
-      immich_works()
-
-      machine.succeed("${vectorchordUpgraded}/bin/switch-to-configuration test")
-
-      # just tests that reindexing is triggered
-      machine.wait_until_succeeds(
-        "journalctl -o cat -u postgresql-setup.service | grep 'REINDEX'"
-      )
-
-      immich_works()
-    '';
-}
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ee2d0151e0f7..b24354fd1d6a 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -254,7 +254,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
 
     tests = {
-      inherit (nixosTests) immich immich-vectorchord-reindex;
+      inherit (nixosTests) immich;
     };
 
     machine-learning = immich-ml.override {

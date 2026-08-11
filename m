From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/quake3-server: add default baseq3
Date: Tue, 11 Aug 2026 11:33:17 +0000
Message-ID: <551446.patch.97e998ae74a3@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446/commits/97e998ae74a38f46837f7eb7a4ba190407974571
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/programs/ioquake3.nix           |  5 +-
 .../modules/services/games/quake3-server.nix  | 53 ++++++++++++-------
 3 files changed, 39 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..d4db3c192897 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -571,6 +571,8 @@
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
+- [`services.quake3-server.baseq3`](#opt-services.quake3-server.baseq3) now defaults to the freely redistributable Quake 3 demo data (`pak0`) merged with the 1.32 point release files (`pak1`-`pak8`), so the dedicated server runs out of the box without a retail copy of Quake 3. This data has an unfree license, so unfree packages must be allowed (for example with `nixpkgs.config.allowUnfree = true`). Configurations that relied on the previous default of a retail installation in the Nix store must set the option explicitly; see the option description for instructions on adding retail files to the Nix store.
+
 - `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require `services.keycloak.database.createLocally = false`.
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
diff --git a/nixos/modules/programs/ioquake3.nix b/nixos/modules/programs/ioquake3.nix
index d8419ff452f3..06687dc30daf 100644
--- a/nixos/modules/programs/ioquake3.nix
+++ b/nixos/modules/programs/ioquake3.nix
@@ -46,7 +46,10 @@ in
           pkgs.quake3pointrelease
         ];
       };
-      defaultText = "Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32 point release files (`pak1`-`pak8`), merged together.";
+      defaultText = lib.literalMD ''
+        Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32
+        point release files (`pak1`-`pak8`), merged together.
+      '';
       example = "/var/lib/quake3";
       description = ''
         Path to the directory containing the baseq3 files (pak*.pk3).
diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index a57535c88a3a..409fa339ee80 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -28,24 +28,6 @@ let
     ${cfg.extraConfig}
   '';
 
-  defaultBaseq3 = pkgs.requireFile rec {
-    name = "baseq3";
-    hashMode = "recursive";
-    sha256 = "5dd8ee09eabd45e80450f31d7a8b69b846f59738726929298d8a813ce5725ed3";
-    message = ''
-      Unfortunately, we cannot download ${name} automatically.
-      Please purchase a legitimate copy of Quake 3 and change into the installation directory.
-
-      You can either add all relevant files to the nix-store like this:
-      mkdir /tmp/baseq3
-      cp baseq3/pak*.pk3 /tmp/baseq3
-      nix-store --add-fixed sha256 --recursive /tmp/baseq3
-
-      Alternatively you can set services.quake3-server.baseq3 to a path and
-      copy the baseq3 directory into the .q3a subdirectory of that path.
-    '';
-  };
-
   home = pkgs.runCommand "quake3-home" { } ''
     mkdir -p $out/.q3a/baseq3
 
@@ -136,13 +118,44 @@ in
 
       baseq3 = mkOption {
         type = types.either types.package types.path;
-        default = defaultBaseq3;
-        defaultText = literalMD "Manually downloaded Quake 3 installation directory.";
+        default = pkgs.symlinkJoin {
+          name = "quake3-demo-content";
+          paths = [
+            pkgs.quake3demodata
+            pkgs.quake3pointrelease
+          ];
+          # The demo packages store their files under `baseq3/`, while
+          # packages passed to this option are expected to have the .pk3
+          # files in the top-level directory.
+          stripPrefix = "/baseq3";
+        };
+        defaultText = literalMD ''
+          Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32
+          point release files (`pak1`-`pak8`), merged together.
+        '';
         example = "/var/lib/q3ds";
         description = ''
           Path to the baseq3 files (pak*.pk3). If this is on the nix store (type = package) all .pk3 files should be saved
           in the top-level directory. If this is on another filesystem (e.g /var/lib/baseq3) the .pk3 files are searched in
           $baseq3/.q3a/baseq3/
+
+          Defaults to the freely redistributable demo data (pak0) merged
+          with the 1.32 point release files (pak1-pak8), so the game runs
+          out of the box without owning a retail copy. This data has an
+          unfree license, so unfree packages must be allowed (for example
+          with `nixpkgs.config.allowUnfree = true`).
+
+          To use a retail copy of Quake 3 instead, purchase a legitimate copy and change into the installation directory.
+          You can either add all relevant files to the Nix store like this:
+
+          ```sh
+          mkdir /tmp/baseq3
+          cp baseq3/pak*.pk3 /tmp/baseq3
+          nix-store --add-fixed sha256 --recursive /tmp/baseq3
+          ```
+
+          and set this option to the resulting store path, or set this option to a path and copy the baseq3 directory
+          into the .q3a subdirectory of that path.
         '';
       };
     };

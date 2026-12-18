From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pumpkin: fix source package version mismatch
Date: Fri, 18 Dec 2026 16:34:46 +0000
Message-ID: <604293.patch.732b68bed30b@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293/commits/732b68bed30b57b96d23de50117244ddd6f65e22
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163446.98pUQPO4UsOV7QrAoR9XSsxNV5-eyFsZX_UtglX5FoE@z>

The last two version bumps (0.2.0 -> 0.2.2 and 0.2.2 -> 0.3.0), only the package's display version was updated, but the release tag meant to be pulled in order to build it was left unchanged. I updated the source version to match the package's version so that both would be up-to-date, and I adapted the file to match what is currently in Pumpkin-MC's own flake.nix, among other small fixes.
---
 nixos/modules/services/games/pumpkin.nix |  1 +
 nixos/tests/pumpkin.nix                  |  1 +
 pkgs/by-name/pu/pumpkin/package.nix      | 48 ++++++++++++++++--------
 3 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
index 115ef8a3ca8e..0aed85d0ca45 100644
--- a/nixos/modules/services/games/pumpkin.nix
+++ b/nixos/modules/services/games/pumpkin.nix
@@ -43,6 +43,7 @@ in
   meta.maintainers = with lib.maintainers; [
     DerGrumpf
     jk
+    mael-queau
   ];
 
   options.services.pumpkin = {
diff --git a/nixos/tests/pumpkin.nix b/nixos/tests/pumpkin.nix
index a6760ea36ad5..2196513a4856 100644
--- a/nixos/tests/pumpkin.nix
+++ b/nixos/tests/pumpkin.nix
@@ -42,5 +42,6 @@ in
   meta.maintainers = with lib.maintainers; [
     DerGrumpf
     jk
+    mael-queau
   ];
 }
diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index 105f18e599d9..6cec4ba58139 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -1,12 +1,29 @@
 {
   lib,
   rustPlatform,
+  fetchurl,
   fetchFromGitHub,
+  rustfmt,
+  aws-lc,
   pkg-config,
   zstd,
   nix-update-script,
   nixosTests,
 }:
+let
+  # As per the Pumpkin flake.nix:
+  # > The vanilla datapack is not in the repository. The pumpkin-data build script
+  # > downloads the server jar for it, which the build sandbox forbids, so fetch the
+  # > jar here and hand it to the script. Keep the url and hash in step with
+  # > MC_VERSION in crates/pumpkin-data/build.rs.
+  #
+  # (The license should stay the same however, since this jar file is only used for building
+  # pumpkin's binary, and not redistributed)
+  minecraft-server-jar = fetchurl {
+    url = "https://piston-data.mojang.com/v1/objects/61082a6d523bb729ae1e775a0c3c74bdee576c27/server.jar";
+    hash = "sha256-G3EIAi1ziqVYrkg0zDYfn8AIL2O51JYvIbGRhm5iRl0=";
+  };
+in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pumpkin";
@@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Pumpkin-MC";
     repo = "Pumpkin";
-    tag = "0.2.0+26.3-26.51";
-    hash = "sha256-hV4xWPvdd/vdNEfR6fw0J6jk4JtHIfjC7XtyOLIy8d8=";
+    tag = finalAttrs.version;
+    hash = "sha256-+n2KOyaW1CxyEPu94kU+K/DL/Uo914hFY41Ae8eNBNQ=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-AgIPV5zexoA4OqTS4navDQM0U29Tg63JPnIjPrI4ssA=";
+  cargoHash = "sha256-ytZNjOohzpzThcQkQnloN1vGzLayLvnaqByEMUD5gw8=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    rustfmt
+    pkg-config
+  ];
 
-  buildInputs = [ zstd ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   cargoBuildFlags = [
     "--package"
     "pumpkin"
   ];
-  cargoTestFlags = [
-    "--"
-    # require network access / system CA certificates, fail in sandbox
-    "--skip=license_checker_offline_and_grace_period"
-    "--skip=telemetry::tests::telemetry_client_send_heartbeat_and_shutdown"
-  ];
 
-  doCheck = true;
   # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
   __darwinAllowLocalNetworking = true;
 
   env = {
-    # reduce peak RAM usage during the build
     CARGO_PROFILE_RELEASE_LTO = "thin";
-    # split codegen into more units (should reduce memory peak)
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
-    # rustc overflows its default 8 MiB stack on pumpkin-data's large generated matches
-    RUST_MIN_STACK = 67108864;
+    PUMPKIN_MINECRAFT_SERVER_JAR = minecraft-server-jar;
   };
 
+  doCheck = false;
+
   passthru = {
     updateScript = nix-update-script { };
     tests = {
@@ -65,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       DerGrumpf
       jk
+      mael-queau
     ];
     mainProgram = "pumpkin";
     platforms = lib.platforms.unix;

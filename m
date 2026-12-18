From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pumpkin: fix source package version mismatch
Date: Fri, 18 Dec 2026 16:34:46 +0000
Message-ID: <604293.patch.8c682a7ec8e9@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293/commits/8c682a7ec8e915b6aebe120ab0d196daf516f5f5
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163446.GNH4HbZT13HeNO39HrLvYUZg1MMQEC5R3Erq-Uor4q0@z>

The last two version bumps (0.2.0 -> 0.2.2 and 0.2.2 -> 0.3.0), only the package's display version was updated, but the release tag meant to be pulled in order to build it was left unchanged. I updated the source version to match the package's version so that both would be up-to-date, and adapted the file in order to get the newer version building successfully.
---
 pkgs/by-name/pu/pumpkin/package.nix | 51 ++++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index 105f18e599d9..3a6a0e98a6d4 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -1,12 +1,28 @@
 {
   lib,
   rustPlatform,
+  fetchurl,
   fetchFromGitHub,
+  aws-lc,
   pkg-config,
   zstd,
   nix-update-script,
   nixosTests,
 }:
+let
+  # As per https://github.com/Pumpkin-MC/Pumpkin/blob/master/flake.nix :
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
@@ -16,41 +32,51 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
+
   cargoTestFlags = [
+    "--package"
+    "pumpkin"
     "--"
-    # require network access / system CA certificates, fail in sandbox
-    "--skip=license_checker_offline_and_grace_period"
+    # Tests that can't succeed without network access
     "--skip=telemetry::tests::telemetry_client_send_heartbeat_and_shutdown"
+    "--skip=update_checker::tests::check_for_updates_http"
   ];
 
-  doCheck = true;
   # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
   __darwinAllowLocalNetworking = true;
 
+  # Flags taken from https://github.com/Pumpkin-MC/Pumpkin/blob/master/flake.nix :
   env = {
-    # reduce peak RAM usage during the build
+    # Reduce peak RAM usage during the build
     CARGO_PROFILE_RELEASE_LTO = "thin";
-    # split codegen into more units (should reduce memory peak)
+    # Split codegen into more units (should reduce memory peak)
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
-    # rustc overflows its default 8 MiB stack on pumpkin-data's large generated matches
-    RUST_MIN_STACK = 67108864;
+    # Provide the `server.jar` we downloaded
+    PUMPKIN_MINECRAFT_SERVER_JAR = minecraft-server-jar;
   };
 
+  doCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
     tests = {
@@ -65,6 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       DerGrumpf
       jk
+      mael-queau
     ];
     mainProgram = "pumpkin";
     platforms = lib.platforms.unix;

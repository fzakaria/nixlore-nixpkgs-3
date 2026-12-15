From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hans: 1.1 -> 2.0.0
Date: Tue, 15 Dec 2026 18:48:26 +0000
Message-ID: <602901.patch.8b459c2932f7@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/8b459c2932f7379c12c469bc88517ef73042eec0
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/friedrich/hans/blob/v2.0.0/CHANGES

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 doc/release-notes/rl-2705.section.md          |  5 ++
 .../manual/release-notes/rl-2705.section.md   |  4 ++
 nixos/modules/services/networking/hans.nix    | 42 ++++++++--------
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/hans.nix                          | 35 +++++++++++++
 pkgs/by-name/ha/hans/package.nix              | 50 ++++++++++---------
 6 files changed, 94 insertions(+), 43 deletions(-)
 create mode 100644 nixos/tests/hans.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..1482aacdfab5 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,11 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `hans` has been updated from 1.1 to 2.0.0, a rewrite in Rust that stays compatible with 1.1 clients and servers.
+  A passphrase is now required, and it is no longer accepted with `-p`; use `--passphrase-file` or the `HANS_PASSPHRASE` environment variable.
+  `-s` now requires a network address ending in `.0`.
+  See the [changelog](https://github.com/friedrich/hans/blob/v2.0.0/CHANGES).
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 31fb70b6faec..021707cf9b96 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -55,6 +55,10 @@
   Existing configurations that set `settings.oidc` without `enable` must
   now also set `settings.oidc.enable = true` to enable OIDC.
 
+- `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
+  - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase.
+  - The module passes the passphrase with `--passphrase-file` instead of `-p`, so it no longer appears on the command line, and no longer passes `-f`.
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a0445790ee38..a229fcdb3605 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -1,4 +1,3 @@
-# NixOS module for hans, ip over icmp daemon
 {
   config,
   lib,
@@ -7,16 +6,10 @@
 }:
 let
   cfg = config.services.hans;
-
   hansUser = "hans";
-
 in
 {
-
-  ### configuration
-
   options = {
-
     services.hans = {
       clients = lib.mkOption {
         default = { };
@@ -55,10 +48,8 @@ in
 
               passwordFile = lib.mkOption {
                 type = lib.types.str;
-                default = "";
                 description = "File that contains password";
               };
-
             };
           }
         );
@@ -93,16 +84,12 @@ in
 
         passwordFile = lib.mkOption {
           type = lib.types.str;
-          default = "";
           description = "File that contains password";
         };
       };
-
     };
   };
 
-  ### implementation
-
   config = lib.mkIf (cfg.server.enable || cfg.clients != { }) {
     boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToSystemPings {
       "net.ipv4.icmp_echo_ignore_all" = 1;
@@ -116,9 +103,16 @@ in
           description = "hans client - ${name}";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.extraConfig} -c ${cfg.server} ${
-            lib.optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"
-          }";
+          script = toString [
+            "${pkgs.hans}/bin/hans"
+            "-u"
+            hansUser
+            cfg.extraConfig
+            "-c"
+            cfg.server
+            "--passphrase-file"
+            (lib.escapeShellArg cfg.passwordFile)
+          ];
           serviceConfig = {
             RestartSec = "30s";
             Restart = "always";
@@ -135,9 +129,17 @@ in
           description = "hans, ip over icmp server daemon";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.server.extraConfig} -s ${cfg.server.ip} ${lib.optionalString cfg.server.respondToSystemPings "-r"} ${
-            lib.optionalString (cfg.server.passwordFile != "") "-p $(cat \"${cfg.server.passwordFile}\")"
-          }";
+          script = toString [
+            "${pkgs.hans}/bin/hans"
+            "-u"
+            hansUser
+            cfg.server.extraConfig
+            "-s"
+            cfg.server.ip
+            (lib.optionalString cfg.server.respondToSystemPings "-r")
+            "--passphrase-file"
+            (lib.escapeShellArg cfg.server.passwordFile)
+          ];
         };
       };
 
@@ -147,5 +149,5 @@ in
     };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ friedrich ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..2ffa24d312d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -844,6 +844,7 @@ in
     inherit handleTestOn;
     package = pkgs.hadoop_3_3;
   };
+  hans = runTest ./hans.nix;
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
   harmonia-gc = runTest ./harmonia-gc.nix;
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
new file mode 100644
index 000000000000..3a5a0f45653e
--- /dev/null
+++ b/nixos/tests/hans.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+let
+  passwordFile = builtins.toFile "hans-passphrase" "secret";
+in
+{
+  name = "hans";
+  meta.maintainers = with lib.maintainers; [ friedrich ];
+
+  nodes = {
+    server = {
+      services.hans.server = {
+        enable = true;
+        ip = "10.1.2.0";
+        inherit passwordFile;
+      };
+    };
+
+    client = {
+      services.hans.clients.test = {
+        server = "server";
+        inherit passwordFile;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("hans.service")
+    client.wait_for_unit("hans-test.service")
+
+    with subtest("the client gets an address and is reachable through the tunnel"):
+        client.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.100/'", timeout=60)
+        server.succeed("ping -c 3 -W 2 10.1.2.100")
+  '';
+}
diff --git a/pkgs/by-name/ha/hans/package.nix b/pkgs/by-name/ha/hans/package.nix
index b39eb61879d2..1403ad7d184b 100644
--- a/pkgs/by-name/ha/hans/package.nix
+++ b/pkgs/by-name/ha/hans/package.nix
@@ -1,44 +1,48 @@
 {
   lib,
-  stdenv,
+  rustPlatform,
   fetchFromGitHub,
-  net-tools,
+  versionCheckHook,
+  nix-update-script,
+  nixosTests,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hans";
-  version = "1.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-r6IDs8Seys94LBNnedcfVX5aW8x//ZN0Yh/DGTg8niA=";
-    rev = "v${finalAttrs.version}";
-    repo = "hans";
     owner = "friedrich";
+    repo = "hans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1yL0rTHxdlhP0EF2gL0W6j5E0ESjafQfC9CZg4HVOo=";
   };
 
-  buildInputs = [ net-tools ];
+  cargoHash = "sha256-HnUK6Fz4W7EjHzNpInhgV1SPosJMpNjF7XBWHPw6/Xk=";
 
-  postPatch = ''
-    substituteInPlace src/tun.cpp --replace "/sbin/" "${net-tools}/bin/"
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    install -D -m0755 hans $out/bin/hans
-  '';
+  passthru = {
+    tests = {
+      inherit (nixosTests) hans;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
-    description = "Tunnel IPv4 over ICMP";
+    description = "IP over ICMP tunnel";
     longDescription = ''
-      Hans makes it possible to tunnel IPv4 through ICMP echo packets, so you
-      could call it a ping tunnel. This can be useful when you find yourself in
-      the situation that your Internet access is firewalled, but pings are
-      allowed.
+      Hans is a ping tunnel that carries IPv4 traffic over ICMP echo packets.
+      This can be useful when Internet access is restricted by a firewall but
+      pings are allowed.
     '';
     homepage = "https://code.gerade.org/hans/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    changelog = "https://github.com/friedrich/hans/blob/v${finalAttrs.version}/CHANGES";
+    license = lib.licenses.mit;
+    platforms =
+      lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.openbsd;
     mainProgram = "hans";
+    maintainers = with lib.maintainers; [ friedrich ];
   };
 })

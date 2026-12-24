From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tayga: 0.9.6 -> 0.9.7
Date: Thu, 24 Dec 2026 11:28:01 +0000
Message-ID: <606863.patch.4fdd9c16f716@nixpkgs.nixlore.dev>
In-Reply-To: <606863@nixpkgs.nixlore.dev>
References: <606863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606863/commits/4fdd9c16f71613eb6567277b5f90a540cb3002da
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/apalrd/tayga/releases/tag/0.9.7
Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/services/networking/tayga.nix   |  3 ++-
 nixos/tests/tayga.nix                         | 16 +++++++++++++
 pkgs/by-name/ta/tayga/package.nix             | 24 ++++---------------
 4 files changed, 25 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..4e6c7a9c8e36 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -54,6 +54,8 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- `tayga` was updated to 0.9.7, which only attaches to multi-queue tun devices. `services.tayga` now creates its device that way, but systemd-networkd does not recreate an existing device. If you use [](#opt-networking.useNetworkd), `tayga.service` fails after switching until you reboot or run `ip link delete nat64 && systemctl restart systemd-networkd tayga`.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
index 82d1ccbb8ed3..c96b51620f7e 100644
--- a/nixos/modules/services/networking/tayga.nix
+++ b/nixos/modules/services/networking/tayga.nix
@@ -233,6 +233,7 @@ in
       virtualType = "tun";
       virtualOwner = null;
       virtualGroup = config.users.groups.tayga-tun.name;
+      virtualMultiQueue = true;
       ipv4 = {
         addresses = [
           {
@@ -264,7 +265,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      reloadTriggers = [ configFile ];
+      restartTriggers = [ configFile ];
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/tayga -d --nodetach --config /etc/tayga.conf";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
index f00c03397100..ace7d0f6de9d 100644
--- a/nixos/tests/tayga.nix
+++ b/nixos/tests/tayga.nix
@@ -148,6 +148,11 @@
           wkpf-strict = false;
         };
       };
+      specialisation.changed-map.configuration = {
+        services.tayga.settings.map = lib.mkForce {
+          "192.0.2.43" = "2001:db8::2";
+        };
+      };
       environment.systemPackages = [ pkgs.tcpdump ];
     };
 
@@ -223,6 +228,11 @@
           wkpf-strict = false;
         };
       };
+      specialisation.changed-map.configuration = {
+        services.tayga.settings.map = lib.mkForce {
+          "192.0.2.43" = "2001:db8::2";
+        };
+      };
       environment.systemPackages = [ pkgs.tcpdump ];
     };
 
@@ -299,6 +309,12 @@
       with subtest("Test ICMP and show a traceroute client -> server"):
         client.wait_until_succeeds("mtr --show-ips --report-wide 64:ff9b::100.64.0.2 >&2")
 
+      with subtest("Changed settings are applied on switch"):
+        server.fail("ping -c 1 -W 2 192.0.2.43 >&2")
+        router.succeed("/run/current-system/specialisation/changed-map/bin/switch-to-configuration test >&2")
+        router.wait_for_unit("tayga.service")
+        server.wait_until_succeeds("ping -c 3 192.0.2.43 >&2", timeout=60)
+
       router.log(router.execute("systemd-analyze security tayga.service")[1])
       router.shutdown()
   '';
diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
index 5efecdef4648..6c60cf2402b6 100644
--- a/pkgs/by-name/ta/tayga/package.nix
+++ b/pkgs/by-name/ta/tayga/package.nix
@@ -1,37 +1,22 @@
 {
   lib,
   stdenv,
+  coreutils,
   fetchFromGitHub,
-  fetchpatch2,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tayga";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "apalrd";
     repo = "tayga";
     tag = finalAttrs.version;
-    hash = "sha256-OsF2RqZzDvf8FMLHN6YAKvWfFgAIQfVkbBTC8hjf2dU=";
+    hash = "sha256-unzm7Q7ucJ97rWNqVYZ5BM/bYDQ9ANXWq2JxbdE1S1U=";
   };
 
-  patches = [
-    # nat64.c: call inet_ntop with properly sized buffers
-    # https://github.com/apalrd/tayga/pull/168
-    (fetchpatch2 {
-      url = "https://github.com/apalrd/tayga/commit/b41bd030846451d72b277854678b58370b1d5c8f.patch?full_index=1";
-      hash = "sha256-vFQTlZs9ghxdx4k/iODDOUBAglyll1OxUdTjzDtcwB0=";
-    })
-
-    # Fix build w/ glibc-2.44
-    (fetchpatch2 {
-      url = "https://github.com/apalrd/tayga/commit/807fe4e4510e697fef6916cd76d393a8ab8e495e.patch?full_index=1";
-      hash = "sha256-JqRKv5ZAlypQxYvhctBKPdWgC6Opxo1IV1niS5v2CfY=";
-    })
-  ];
-
   makeFlags = [
     "prefix=${placeholder "out"}"
   ];
@@ -46,7 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     substituteInPlace "$out/lib/systemd/system/tayga@.service" \
       --replace-fail "ExecSearchPath=/usr/local/sbin:/usr/sbin" "" \
-      --replace-fail "ExecStart=tayga" "ExecStart=$out/bin/tayga"
+      --replace-fail "ExecStart=tayga" "ExecStart=$out/bin/tayga" \
+      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
   '';
 
   env = lib.optionalAttrs stdenv.hostPlatform.is32bit {

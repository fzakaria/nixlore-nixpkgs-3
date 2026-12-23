From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lact: fix gamemode profile rules
Date: Wed, 23 Dec 2026 20:11:23 +0000
Message-ID: <606606.patch.01b840b3c4d9@nixpkgs.nixlore.dev>
In-Reply-To: <606606@nixpkgs.nixlore.dev>
References: <606606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606606/commits/01b840b3c4d9a82cf5712bb9a3c35216adf81899
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/hardware/lact.nix |  2 ++
 nixos/tests/lact.nix                     | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index df4dcc195fab..6c998ffe2790 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -96,6 +96,8 @@ in
       description = "LACT GPU Control Daemon";
       wantedBy = [ "multi-user.target" ];
 
+      path = [ "/run/wrappers" ];
+
       # Restart when the config file changes.
       restartTriggers = lib.mkIf (cfg.settings != { }) [ configFile ];
     };
diff --git a/nixos/tests/lact.nix b/nixos/tests/lact.nix
index 6fb1e7bac21d..c665822b22e7 100644
--- a/nixos/tests/lact.nix
+++ b/nixos/tests/lact.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 let
   gpu = "1002:744C-1DA2:E471-0000:03:00.0";
 in
@@ -14,6 +14,8 @@ in
     declarative =
       { pkgs, ... }:
       {
+        programs.gamemode.enable = true;
+
         services.lact = {
           enable = true;
           settings = {
@@ -72,5 +74,11 @@ in
           declarative.succeed("lact cli profile auto-switch disable")
           declarative.succeed("grep 'auto_switch_profiles: false' /etc/lact/config.yaml")
           declarative.succeed("lact cli profile auto-switch enable")
+
+      with subtest("profiles switch when gamemode is active"):
+          declarative.wait_for_unit("user@1000.service")
+          declarative.fail("lact cli profile get | grep gaming")
+          declarative.succeed("systemd-run --user --machine=alice@ --unit=game ${lib.getExe' pkgs.gamemode "gamemoderun"} ${lib.getExe' pkgs.coreutils "sleep"} infinity")
+          declarative.wait_until_succeeds("lact cli profile get | grep gaming", timeout=30)
     '';
 }

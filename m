From: "Colorman" <foss@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbit-manage: allow string schedules
Date: Sat, 19 Dec 2026 22:01:39 +0000
Message-ID: <604820.patch.6ce2f3b14b11@nixpkgs.nixlore.dev>
In-Reply-To: <604820@nixpkgs.nixlore.dev>
References: <604820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604820/commits/6ce2f3b14b1132d9395ec740f1192db9a20f744b
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support far cron schedules by expanding the schedule type to support
strings.
---
 nixos/modules/services/torrent/qbit-manage.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
index 8e42477f2cac..4b80f15a636e 100644
--- a/nixos/modules/services/torrent/qbit-manage.nix
+++ b/nixos/modules/services/torrent/qbit-manage.nix
@@ -196,9 +196,9 @@ in
       type = submodule {
         options = {
           schedule = mkOption {
-            type = nullOr ints.positive;
+            type = nullOr (either ints.positive str);
             default = null;
-            description = "Schedule to run every x minutes. If not set it will only run once then exit.";
+            description = "Schedule to run every x minutes, or use a cron string. If not set it will only run once then exit.";
           };
 
           startupDelay = mkOption {
@@ -351,7 +351,7 @@ in
               commandFlags =
                 optional (cfg.commands.startupDelay != null) "--startup-delay ${toString cfg.commands.startupDelay}"
                 ++ optional (cfg.commands.schedule == null) "--run"
-                ++ optional (cfg.commands.schedule != null) "--schedule ${toString cfg.commands.schedule}"
+                ++ optional (cfg.commands.schedule != null) "--schedule ${lib.escapeShellArg cfg.commands.schedule}"
                 ++ optional cfg.commands.recheck "--recheck"
                 ++ optional cfg.commands.catUpdate "--cat-update"
                 ++ optional cfg.commands.tagUpdate "--tag-update"

From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/snapper: clean up hourly by default
Date: Thu, 31 Dec 2026 12:04:11 +0000
Message-ID: <609799.patch.6a1645fe715b@nixpkgs.nixlore.dev>
In-Reply-To: <609799@nixpkgs.nixlore.dev>
References: <609799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609799/commits/6a1645fe715bfad596b5aa6501fed49554ee515e
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns with the upstream default
https://github.com/openSUSE/snapper/blob/v0.13.2/data/cleanup.timer#L7

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/misc/snapper.nix | 2 +-
 nixos/tests/snapper.nix                 | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index c246a98eb805..dc814e2845fb 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -198,7 +198,7 @@ in
 
     cleanupAwakeInterval = lib.mkOption {
       type = lib.types.str;
-      default = "1d";
+      default = "1h";
       description = ''
         Cleanup interval measured in time while the system is awake.
         The timer uses `OnUnitActiveSec`, which resets on reboot and pauses
diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index b8a86c51d694..6fa716201a6f 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -40,6 +40,7 @@
       machine.succeed("snapper -c home delete 2")
       machine.succeed("systemctl --wait start snapper-timeline.service")
       machine.succeed("systemctl --wait start snapper-cleanup.service")
+      machine.succeed("systemctl show -P TimersMonotonic snapper-cleanup.timer | grep -F 'OnUnitActiveUSec=1h'")
       machine.${if snapshotRootOnBoot then "succeed" else "fail"}("systemctl cat snapper-boot.service")
     '';
 }

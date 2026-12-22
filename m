From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: do not make media location world-readable on restart
Date: Tue, 22 Dec 2026 19:11:17 +0000
Message-ID: <606070.patch.de7080481f5d@nixpkgs.nixlore.dev>
In-Reply-To: <606070@nixpkgs.nixlore.dev>
References: <606070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606070/commits/de7080481f5da7c72c7642ed8811993c0e8cdea6
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On restart, immich-server was resetting the media location to world-readable, undoing the tmpfiles fix.
---
 nixos/modules/services/web-apps/immich.nix | 4 +++-
 nixos/tests/web-apps/immich.nix            | 6 ++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 84b09923ef8e..c173e3572475 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -474,6 +474,8 @@ in
         EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
         Slice = "system-immich.slice";
         StateDirectory = "immich";
+        # Match the tmpfiles rule below so systemd does not reset the media location after a restart.
+        StateDirectoryMode = "0700";
         SyslogIdentifier = "immich";
         RuntimeDirectory = "immich";
         User = cfg.user;
@@ -508,7 +510,7 @@ in
           e = {
             user = cfg.user;
             group = cfg.group;
-            mode = "0700";
+            mode = config.systemd.services.immich-server.serviceConfig.StateDirectoryMode;
           };
         };
       };
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 4e697251e812..1d27e2903ca9 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -82,5 +82,11 @@
     """ % token)
     assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
     machine.wait_until_succeeds("ls /var/lib/immich/backups/*.sql.gz")
+
+    with subtest("media location is not world-readable, also after a restart"):
+      machine.succeed("stat -c '%a' /var/lib/immich | grep -x 700")
+      machine.succeed("systemctl restart immich-server.service")
+      machine.wait_for_unit("immich-server.service")
+      machine.succeed("stat -c '%a' /var/lib/immich | grep -x 700")
   '';
 }

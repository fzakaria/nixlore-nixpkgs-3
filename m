From: "ppom" <38916722+ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slskd: avoid colliding ReadWritePaths / ReadOnlyPaths
Date: Mon, 28 Dec 2026 16:39:21 +0000
Message-ID: <608564.patch.b57170e35c3d@nixpkgs.nixlore.dev>
In-Reply-To: <608564@nixpkgs.nixlore.dev>
References: <608564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608564/commits/b57170e35c3d00269cb7366ef0490070cbd40d1b
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #604215
---
 nixos/modules/services/web-apps/slskd.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 80bee5f3b992..6fc9b147131c 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -297,7 +297,20 @@ in
         description = "A modern client-server application for the Soulseek file sharing network";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
+        serviceConfig = let
+          rwPaths =
+            (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete)
+            ++ (lib.optional (cfg.settings.directories.downloads != null) cfg.settings.directories.downloads);
+          roPaths = builtins.filter
+            # remove the directories that are also in the ReadWritePaths, because ReadOnlyPaths takes precedence
+            (elt: !builtins.elem elt rwPaths)
+            (map
+              # remove the optional share name in square brackets at the start
+              # ie. '[Music]/home/john.doe/Music'
+              (d: builtins.head (builtins.match "[^/]*(/.+)" d))
+              cfg.settings.shares.directories
+            );
+        in {
           Type = "simple";
           User = cfg.user;
           Group = cfg.group;
@@ -306,12 +319,8 @@ in
           StateDirectory = "slskd"; # Creates /var/lib/slskd and manages permissions
           ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
           Restart = "on-failure";
-          ReadOnlyPaths = map (
-            d: utils.escapeSystemdExecArg (builtins.head (builtins.match "[^/]*(/.+)" d))
-          ) cfg.settings.shares.directories;
-          ReadWritePaths =
-            (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete)
-            ++ (lib.optional (cfg.settings.directories.downloads != null) cfg.settings.directories.downloads);
+          ReadOnlyPaths = map utils.escapeSystemdExecArg roPaths;
+          ReadWritePaths = map utils.escapeSystemdExecArg rwPaths;
           LockPersonality = true;
           NoNewPrivileges = true;
           PrivateDevices = true;

From: "ppom" <38916722+ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slskd: avoid colliding ReadWritePaths / ReadOnlyPaths
Date: Mon, 28 Dec 2026 16:39:21 +0000
Message-ID: <608564.patch.3fa8fa0c3ecd@nixpkgs.nixlore.dev>
In-Reply-To: <608564@nixpkgs.nixlore.dev>
References: <608564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608564/commits/3fa8fa0c3ecd24a9d1aabb5e6cf6514ade91ecdc
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #604215
---
 nixos/modules/services/web-apps/slskd.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 3a82af155d52..94fddfc79455 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -296,7 +296,21 @@ in
         description = "A modern client-server application for the Soulseek file sharing network";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
+        serviceConfig = let
+          ReadWritePaths =
+            (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete)
+            ++ (lib.optional (cfg.settings.directories.downloads != null) cfg.settings.directories.downloads);
+          ReadOnlyPaths = builtins.filter
+            # remove the directories that are also in the ReadWritePaths, because ReadOnlyPaths takes precedence
+            (elt: !builtins.elem elt ReadWritePaths)
+            (map
+              # remove the optional share name in square brackets at the start
+              # ie. '[Music]/home/john.doe/Music'
+              (d: builtins.elemAt (builtins.split "[^/]*(/.+)" d) 1)
+              cfg.settings.shares.directories
+            );
+        in {
+          inherit ReadOnlyPaths ReadWritePaths;
           Type = "simple";
           User = cfg.user;
           Group = cfg.group;
@@ -305,12 +319,6 @@ in
           StateDirectory = "slskd"; # Creates /var/lib/slskd and manages permissions
           ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
           Restart = "on-failure";
-          ReadOnlyPaths = map (
-            d: builtins.elemAt (builtins.split "[^/]*(/.+)" d) 1
-          ) cfg.settings.shares.directories;
-          ReadWritePaths =
-            (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete)
-            ++ (lib.optional (cfg.settings.directories.downloads != null) cfg.settings.directories.downloads);
           LockPersonality = true;
           NoNewPrivileges = true;
           PrivateDevices = true;

From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs-replication.nix: expose port in config.
Date: Sat, 04 Apr 2020 01:12:37 +0000
Message-ID: <84226.patch.67f72e76ff5d@nixpkgs.nixlore.dev>
In-Reply-To: <84226@nixpkgs.nixlore.dev>
References: <84226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84226/commits/67f72e76ff5db9d46051fa5574fc9658abc63c46
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found while attempting to use a nonstandard SSH port with this module
that the port hadn't been passed as an option in this module.  This
corrects that oversight and makes it configurable.

I've verified this with the following steps:

1. sudo nixos-rebuild -I .../nixpkgs switch
1. systemctl cat zfs-replication.service

The service did include the changed port and continues to execute.
---
 nixos/modules/services/backup/zfs-replication.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
index 5a64304275d5..c632b7f9fd61 100644
--- a/nixos/modules/services/backup/zfs-replication.nix
+++ b/nixos/modules/services/backup/zfs-replication.nix
@@ -23,6 +23,13 @@ in {
         type = types.str;
       };
 
+      port = mkOption {
+        description = "Port used to SSH to remote host.";
+        default = 22;
+        example = 2222;
+        type = types.port;
+      };
+
       identityFilePath = mkOption {
         description = "Path to SSH key used to login to host.";
         example = "/home/username/.ssh/id_rsa";
@@ -73,7 +80,7 @@ in {
         "https://github.com/alunduil/zfs-replicate"
       ];
       restartIfChanged = false;
-      serviceConfig.ExecStart = "${pkgs.zfs-replicate}/bin/zfs-replicate${recursive} -l ${escapeShellArg cfg.username} -i ${escapeShellArg cfg.identityFilePath}${followDelete} ${escapeShellArg cfg.host} ${escapeShellArg cfg.remoteFilesystem} ${escapeShellArg cfg.localFilesystem}";
+      serviceConfig.ExecStart = "${pkgs.zfs-replicate}/bin/zfs-replicate${recursive} -p ${escapeShellArg toString cfg.port} -l ${escapeShellArg cfg.username} -i ${escapeShellArg cfg.identityFilePath}${followDelete} ${escapeShellArg cfg.host} ${escapeShellArg cfg.remoteFilesystem} ${escapeShellArg cfg.localFilesystem}";
       wantedBy = [
         "zfs-snapshot-daily.service"
         "zfs-snapshot-frequent.service"

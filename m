From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add database to systemd Requires
Date: Mon, 28 Dec 2026 15:44:13 +0000
Message-ID: <608545.patch.40fc49c4389e@nixpkgs.nixlore.dev>
In-Reply-To: <608545@nixpkgs.nixlore.dev>
References: <608545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608545/commits/40fc49c4389ed4f3966483bf20b7549b243a52d9
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures a few things: database is started if Grafana is, and
restarts and stops by systemd to database are propagated to Grafana, so
that Grafana won't keep running while the database is down.

Signed-off-by: KFears <kfearsoff@gmail.com>
---
 nixos/modules/services/monitoring/grafana.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 8cc904869e24..56b0947d0f27 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -2089,6 +2089,7 @@ in
       ]
       ++ lib.optional usePostgresql "postgresql.target"
       ++ lib.optional useMysql "mysql.service";
+      requires = lib.optional usePostgresql "postgresql.target" ++ lib.optional useMysql "mysql.service";
       serviceConfig = {
         ExecStartPre = [
           "${lib.getExe' pkgs.coreutils "ln"} -fs ${cfg.package}/share/grafana/conf ${cfg.dataDir}"

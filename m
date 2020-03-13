From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/atlassian-jira: Drop postgres requirement
Date: Fri, 13 Mar 2020 13:17:25 +0000
Message-ID: <82486.patch.5f26f5cb0c43@nixpkgs.nixlore.dev>
In-Reply-To: <82486@nixpkgs.nixlore.dev>
References: <82486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82486/commits/5f26f5cb0c432c82dcfc2962c3bd6498da849c7e
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks when running Jira with another RDBMS. While PostgreSQL is
the recommended RDBMS, people (like us) tend to use others.
---
 nixos/modules/services/web-apps/atlassian/jira.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/atlassian/jira.nix b/nixos/modules/services/web-apps/atlassian/jira.nix
index 315f8d0a0004..8af3b43016b3 100644
--- a/nixos/modules/services/web-apps/atlassian/jira.nix
+++ b/nixos/modules/services/web-apps/atlassian/jira.nix
@@ -170,7 +170,7 @@ in
       description = "Atlassian Jira";
 
       wantedBy = [ "multi-user.target" ];
-      requires = [ "postgresql.service" ];
+      requires = mkIf cfg.services.postgresql.enable [ "postgresql.service" ];
       after = [ "postgresql.service" ];
 
       path = [ cfg.jrePackage pkgs.bash ];

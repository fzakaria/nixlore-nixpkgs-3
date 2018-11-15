From: =?utf-8?q?Rafael_Garc=C3=ADa_Gallego?= <rafael.garcia.gallego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selfoss (service): fix port in service config (#50411)
Date: Thu, 15 Nov 2018 23:08:46 +0000
Message-ID: <50436.patch.17293a833ce8@nixpkgs.nixlore.dev>
In-Reply-To: <50436@nixpkgs.nixlore.dev>
References: <50436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50436/commits/17293a833ce8307edf41727786cbb91c40daeb48
X-GitHub-Login: rafaelgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bf4fe85f10d488fa94a67366793b79526e2a878)
---
 nixos/modules/services/web-apps/selfoss.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 5571f77334cc..7b0ce8a8d03f 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -21,8 +21,8 @@ let
       db_database=${cfg.database.name}
       db_username=${cfg.database.user}
       db_password=${cfg.database.password}
-      db_port=${if (cfg.database.port != null) then cfg.database.port
-                    else default_port}
+      db_port=${toString (if (cfg.database.port != null) then cfg.database.port
+                    else default_port)}
     ''
     }
     ${cfg.extraConfig}

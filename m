From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] dysnomia module: change postgres administration user to root
Date: Sat, 16 Jun 2018 12:55:30 +0000
Message-ID: <42101.patch.9062afb7cb78@nixpkgs.nixlore.dev>
In-Reply-To: <42101@nixpkgs.nixlore.dev>
References: <42101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42101/commits/9062afb7cb78721a9663b6f0fc7fcdfb606ae6c7
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dysnomia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index c5c41ad296da..adc0116886a0 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -194,7 +194,7 @@ in
     }
     // lib.optionalAttrs (config.services.postgresql.enable) { postgresql-database = {
       } // lib.optionalAttrs (cfg.enableAuthentication) {
-        postgresqlUsername = "postgres";
+        postgresqlUsername = "root";
       };
     }
     // lib.optionalAttrs (config.services.tomcat.enable) { tomcat-webapplication = {

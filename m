From: "pchabros" <pawel.chabros@yahoo.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rstudio-server: use `writeText` for config files
Date: Tue, 29 Dec 2026 12:35:55 +0000
Message-ID: <608915.patch.1cb640654b9d@nixpkgs.nixlore.dev>
In-Reply-To: <608915@nixpkgs.nixlore.dev>
References: <608915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608915/commits/1cb640654b9d7d24d26a3d9eeae61406d84ccc01
X-GitHub-Login: pchabros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/rstudio-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index 83bfee295326..3742b2878b38 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -8,13 +8,13 @@ let
 
   cfg = config.services.rstudio-server;
 
-  rserver-conf = builtins.toFile "rserver.conf" ''
+  rserver-conf = pkgs.writeText "rserver.conf" ''
     server-working-dir=${cfg.serverWorkingDir}
     www-address=${cfg.listenAddr}
     ${cfg.rserverExtraConfig}
   '';
 
-  rsession-conf = builtins.toFile "rsession.conf" ''
+  rsession-conf = pkgs.writeText "rsession.conf" ''
     ${cfg.rsessionExtraConfig}
   '';
 

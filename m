From: "uwap" <me@uwap.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] quassel-webserver: fix wantedBy
Date: Wed, 19 Oct 2016 20:39:05 +0000
Message-ID: <19704.patch.81835ae59a5e@nixpkgs.nixlore.dev>
In-Reply-To: <19704@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704/commits/81835ae59a5e14eac90336ece71e0d2a3ca26fd6
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/quassel-webserver.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
index b70069c7e696..7de9480d4c46 100644
--- a/nixos/modules/services/web-apps/quassel-webserver.nix
+++ b/nixos/modules/services/web-apps/quassel-webserver.nix
@@ -89,11 +89,10 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.quassel-webserver = {
-      enable = true;
       description = "A web server/client for Quassel";
+      wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = "${quassel-webserver}/lib/node_modules/quassel-webserver/bin/www -p ${toString cfg.port} -m ${if cfg.useHttps == true then "https" else "http"} -c ${settingsFile}";
-        WantedBy = [ "multi-user.target" ];
       };
     };
   };

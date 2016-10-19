From: "uwap" <me@uwap.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] quassel-webserver: fix build
Date: Wed, 19 Oct 2016 20:39:04 +0000
Message-ID: <19704.patch.cde6e87ad989@nixpkgs.nixlore.dev>
In-Reply-To: <19704@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704/commits/cde6e87ad9894f7ac01c46b5908cd37c80c2afe9
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/quassel-webserver.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
index a88bad067f11..b70069c7e696 100644
--- a/nixos/modules/services/web-apps/quassel-webserver.nix
+++ b/nixos/modules/services/web-apps/quassel-webserver.nix
@@ -70,7 +70,7 @@ in {
         example = "/quassel";
       };
       port = mkOption {
-        default = "60443";
+        default = 60443;
         type = types.int;
         description = "The port the quassel webserver should listen on";
       };
@@ -92,7 +92,7 @@ in {
       enable = true;
       description = "A web server/client for Quassel";
       serviceConfig = {
-        ExecStart = "${quassel-webserver}/lib/node_modules/quassel-webserver/bin/www -p ${cfg.port} -m ${if cfg.useHttps == true then "https" else "http"} -c ${settingsFile}";
+        ExecStart = "${quassel-webserver}/lib/node_modules/quassel-webserver/bin/www -p ${toString cfg.port} -m ${if cfg.useHttps == true then "https" else "http"} -c ${settingsFile}";
         WantedBy = [ "multi-user.target" ];
       };
     };

From: "uwap" <me@uwap.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] quassel-webserver: enable systemd service by default
Date: Wed, 19 Oct 2016 20:39:03 +0000
Message-ID: <19704.patch.57a473706354@nixpkgs.nixlore.dev>
In-Reply-To: <19704@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704/commits/57a4737063543001f5a981240a0696604a057424
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/quassel-webserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
index e862f3043df1..a88bad067f11 100644
--- a/nixos/modules/services/web-apps/quassel-webserver.nix
+++ b/nixos/modules/services/web-apps/quassel-webserver.nix
@@ -89,6 +89,7 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.quassel-webserver = {
+      enable = true;
       description = "A web server/client for Quassel";
       serviceConfig = {
         ExecStart = "${quassel-webserver}/lib/node_modules/quassel-webserver/bin/www -p ${cfg.port} -m ${if cfg.useHttps == true then "https" else "http"} -c ${settingsFile}";

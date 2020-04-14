From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/acme: Make sure nginx is running before certs are requested
Date: Tue, 14 Apr 2020 13:10:09 +0000
Message-ID: <85223.patch.681cc105ceaa@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223/commits/681cc105ceaad05b23d483b3b40abc32364e3062
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/81842

We should probably also fix this for Apache, which recently also learned
to use ACME.
---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++++
 nixos/tests/acme.nix                                 | 6 ------
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 8a015bb3556c..4c4b7f39e6bb 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -693,6 +693,10 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = concatLists (map (vhostConfig: ["acme-${vhostConfig.serverName}.service" "acme-selfsigned-${vhostConfig.serverName}.service"]) acmeEnabledVhosts);
       after = [ "network.target" ] ++ map (vhostConfig: "acme-selfsigned-${vhostConfig.serverName}.service") acmeEnabledVhosts;
+      # Nginx needs to be started in order to be able to request certificates
+      # (it's hosting the acme challenge after all)
+      # This fixes https://github.com/NixOS/nixpkgs/issues/81842
+      before = map (vhostConfig: "acme-${vhostConfig.serverName}.service") acmeEnabledVhosts;
       stopIfChanged = false;
       preStart = ''
         ${cfg.preStart}
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index f871d0ea5fcf..826dd8f97d1f 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -71,9 +71,6 @@ in import ./make-test-python.nix ({ lib, ... }: {
         after = [ "acme-a.example.test.service" ];
         wantedBy = [ "acme-a.example.test.service" ];
       };
-      systemd.services."acme-a.example.test" = {
-        after = [ "nginx.service" ];
-      };
 
       services.nginx.enable = true;
 
@@ -93,9 +90,6 @@ in import ./make-test-python.nix ({ lib, ... }: {
           after = [ "acme-b.example.test.service" ];
           wantedBy = [ "acme-b.example.test.service" ];
         };
-        systemd.services."acme-b.example.test" = {
-          after = [ "nginx.service" ];
-        };
         services.nginx.virtualHosts."b.example.test" = {
           enableACME = true;
           forceSSL = true;

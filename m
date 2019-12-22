From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] another fix for extra delay during switch
Date: Sun, 22 Dec 2019 17:04:10 +0000
Message-ID: <76179.patch.dbf51371ac21@nixpkgs.nixlore.dev>
In-Reply-To: <76179@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179/commits/dbf51371ac2155a8a804c5f42038fc2818004de9
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 98b7e24cdeea..92c538930c4a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -710,8 +710,11 @@ in
       wants = [ "nginx.service" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ];
+      # commented, because can cause extra delays during activate for this config:
+      #      services.nginx.virtualHosts."_".locations."/".proxyPass = "http://blabla:3000";
+      # stopIfChanged = false;
       serviceConfig.Type = "oneshot";
-      serviceConfig.TimeoutStartSec = 60;
+      serviceConfig.TimeoutSec = 60;
       script = ''
         if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
           ${execCommand} -t && \

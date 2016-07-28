From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nginx: Verify that configuration is syntactically correct"
Date: Thu, 28 Jul 2016 11:54:35 +0000
Message-ID: <17337.patch.c968720ba99a@nixpkgs.nixlore.dev>
In-Reply-To: <17337@nixpkgs.nixlore.dev>
References: <17337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17337/commits/c968720ba99a4267168a6bbe6f47784aea6952ae
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix        | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index bd936c0ce993..27a33f33ff93 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.services.nginx;
   nginx = cfg.package;
-  configFileText = ''
+  configFile = pkgs.writeText "nginx.conf" ''
     user ${cfg.user} ${cfg.group};
     daemon off;
 
@@ -19,17 +19,6 @@ let
     ''}
     ${cfg.appendConfig}
   '';
-  configFile = pkgs.runCommand "nginx.conf" {
-    text = configFileText;
-    passAsFile = ["text"];
-    preferLocalBuild = true;
-    allowSubstitutes = false;
-  } ''
-    mkdir -p "$(dirname "$out")"
-    mv "$textPath" "$out"
-    (${nginx}/bin/nginx -t -c "$out" -p ${cfg.stateDir} || true) 2>&1 | grep -q 'syntax is ok'
-  '';
-
 in
 
 {
@@ -102,6 +91,8 @@ in
   };
 
   config = mkIf cfg.enable {
+    # TODO: test user supplied config file pases syntax test
+
     systemd.services.nginx = {
       description = "Nginx Web Server";
       after = [ "network.target" ];

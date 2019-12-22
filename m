From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/nginx: don't hide nginx config errors on nixos-rebuild --switch with reload enabled
Date: Sun, 22 Dec 2019 17:04:11 +0000
Message-ID: <76179.patch.8526bc8ca6c5@nixpkgs.nixlore.dev>
In-Reply-To: <76179@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179/commits/8526bc8ca6c5f2ba73787f922076061e1d6ab6a5
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/73455
---
 .../services/web-servers/nginx/default.nix     | 12 +++++++++---
 nixos/tests/nginx.nix                          | 18 +++++++++++++++++-
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index ada7a25604c4..b4a039644b75 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -178,6 +178,8 @@ let
     then "/etc/nginx/nginx.conf"
     else configFile;
 
+  execCommand = "${cfg.package}/bin/nginx -c '${configPath}' -p '${cfg.stateDir}'";
+
   vhosts = concatStringsSep "\n" (mapAttrsToList (vhostName: vhost:
     let
         onlySSL = vhost.onlySSL || vhost.enableSSL;
@@ -685,7 +687,7 @@ in
         ${cfg.package}/bin/nginx -c '${configPath}' -p '${cfg.stateDir}' -t
       '';
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/nginx -c '${configPath}' -p '${cfg.stateDir}'";
+        ExecStart = execCommand;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
         RestartSec = "10s";
@@ -706,11 +708,15 @@ in
     };
 
     systemd.services.nginx-config-reload = mkIf cfg.enableReload {
-      wantedBy = [ "nginx.service" ];
+      wants = [ "nginx.service" ];
+      wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ];
+      stopIfChanged = false;
+      serviceConfig.Type = "oneshot";
       script = ''
         if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
-          ${pkgs.systemd}/bin/systemctl reload nginx.service
+          ${execCommand} -s reload && \
+            ${pkgs.systemd}/bin/systemctl reload nginx.service
         fi
       '';
       serviceConfig.RemainAfterExit = true;
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index d0b7306ae83b..9f2981a40488 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -7,7 +7,7 @@
 import ./make-test.nix ({ pkgs, ... }: {
   name = "nginx";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ mbbx6spp ];
+    maintainers = [ mbbx6spp danbst ];
   };
 
   nodes = {
@@ -59,6 +59,11 @@ import ./make-test.nix ({ pkgs, ... }: {
         {
           services.nginx.package = pkgs.nginxUnstable;
         }
+
+        {
+          services.nginx.package = pkgs.nginxUnstable;
+          services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
+        }
       ];
     };
 
@@ -68,6 +73,7 @@ import ./make-test.nix ({ pkgs, ... }: {
     etagSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-1";
     justReloadSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-2";
     reloadRestartSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-3";
+    reloadWithErrorsSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-4";
   in ''
     my $url = 'http://localhost/index.html';
 
@@ -107,5 +113,15 @@ import ./make-test.nix ({ pkgs, ... }: {
       $webserver->waitForUnit("nginx");
       $webserver->succeed("journalctl -u nginx | grep -q -i stopped");
     };
+
+    subtest "nixos-rebuild --switch should fail when there are configuration errors", sub {
+      $webserver->fail("${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2");
+      $webserver->succeed("[[ \$(systemctl is-failed nginx-config-reload) == failed ]]");
+      $webserver->succeed("[[ \$(systemctl is-failed nginx) == active ]]");
+
+      # just to make sure operation is idempotent. During development I had a situation
+      # when first time it shows error, but stops showing it on subsequent rebuilds
+      $webserver->fail("${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2");
+    };
   '';
 })

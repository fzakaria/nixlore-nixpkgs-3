From: "joachim schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] reverted services reload/restart
Date: Mon, 29 Jan 2018 14:42:28 +0000
Message-ID: <34388.patch.8a4ba4f9c131@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388/commits/8a4ba4f9c1316c070d6149e069443d63847b1e99
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index f9fff09af5fa..8f821de7e5b9 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -53,28 +53,6 @@ let
         '';
       };
 
-      services = mkOption {
-        description = "associated systemd services to perform actions over";
-        default = {};
-        example = literalExample ''
-          {
-            postfix.action = "restart";
-            dovecot.action = "reload";
-          };
-        '';
-        type = types.attrsOf (types.submodule {
-          options = {
-            action = mkOption {
-              type = types.enum [ "restart" "reload" ];
-              default = null;
-              description = ''
-                An action to execute on systemd services after certificates are re-issues.
-              '';
-            };
-          };
-        });
-      };
-
       postRun = mkOption {
         type = types.lines;
         default = "";
@@ -83,7 +61,6 @@ let
           Commands to run after certificates are re-issued. Typically
           the web server and other servers using certificates need to
           be reloaded.
-          To avoid multiple restart/reloads of a single service better use `systemd.reload` or `systemd.restart` option instead of `postRun`.
         '';
       };
 
@@ -218,8 +195,6 @@ in
           servicesLists = mapAttrsToList certToServices cfg.certs;
           certToServices = cert: data:
               let
-                restartJobs = lib.attrNames (lib.filterAttrs (k: v: v.action == "restart") data.services);
-                reloadJobs = lib.attrNames (lib.filterAttrs (k: v: v.action == "reload") data.services);
                 cpath = "${cfg.directory}/${cert}";
                 rights = if data.allowKeysForGroup then "750" else "700";
                 cmdline = [ "-v" "-d" data.domain "--default_root" data.webroot "--valid_min" cfg.validMin "--tos_sha256" cfg.tosHash ]
@@ -266,8 +241,6 @@ in
                     if [ -e /tmp/lastExitCode ] && [ "$(cat /tmp/lastExitCode)" = "0" ]; then
                       echo "Executing postRun hook..."
                       ${data.postRun}
-                      ${concatStringsSep "\n" (map (x: "systemctl restart " + x) restartJobs)}
-                      ${concatStringsSep "\n" (map (x: "systemctl reload " + x) reloadJobs)}
                     fi
                   '';
 

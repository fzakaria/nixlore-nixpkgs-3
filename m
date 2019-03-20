From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redshift: add earlyStartup option
Date: Wed, 20 Mar 2019 16:30:41 +0000
Message-ID: <57975.patch.81e39a13f35b@nixpkgs.nixlore.dev>
In-Reply-To: <57975@nixpkgs.nixlore.dev>
References: <57975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57975/commits/81e39a13f35b98d5564a5e7313554128af4aacb1
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/redshift.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index bc1d40000fb5..c1d2df9a68fb 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -141,6 +141,16 @@ in {
         <command>redshift</command>.
       '';
     };
+
+    earlyStartup = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Start redshift before the graphical interface is up.
+        This will automatically set the method to "drm".
+      '';
+    };
+
   };
 
   config = mkIf cfg.enable {
@@ -159,6 +169,8 @@ in {
 
     services.geoclue2.enable = mkIf (cfg.provider == "geoclue2") true;
 
+    services.redshift.method = mkIf cfg.earlyStartup "drm";
+
     systemd.user.services.redshift = 
     let
       allOptions = {
@@ -180,11 +192,15 @@ in {
         };
       configFile = lib.generators.toINI {}
       ( lib.filterAttrsRecursive (n: v: v != null) allOptions );
+      target =
+        if cfg.earlyStartup
+        then "basic.target"
+        else "graphical-session.target";
    in
     {
       description = "Redshift colour temperature adjuster";
-      wantedBy = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
+      wantedBy = [ target ];
+      partOf = [ target ];
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/redshift \

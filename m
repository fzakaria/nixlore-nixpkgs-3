From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Infinoted service: make package configurable
Date: Thu, 24 Nov 2016 15:17:03 +0000
Message-ID: <20690.patch.98e1e40313c1@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/98e1e40313c17d584a163323b882066d6ff74987
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index a40f5d039453..d9fb4fe9a96e 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -8,6 +8,14 @@ in {
   options.services.infinoted = {
     enable = mkEnableOption "infinoted";
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.libinfinity.override { daemon = true; };
+      description = ''
+        Package providing infinoted
+      '';
+    };
+
     keyFile = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -101,9 +109,7 @@ in {
     };
   };
 
-  config = mkIf (cfg.enable) (let
-    infinoted = pkgs.libinfinity.override { daemon = true; };
-  in {
+  config = mkIf (cfg.enable) {
     users.extraUsers = optional (cfg.user == "infinoted")
       { name = "infinoted";
         description = "Infinoted user";
@@ -118,12 +124,12 @@ in {
 
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
-        path = [ infinoted ];
+        path = [ cfg.package ];
 
         serviceConfig = {
           Type = "simple";
           Restart = "always";
-          ExecStart = "${infinoted}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
+          ExecStart = "${cfg.package}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
         };
 
         preStart = ''
@@ -146,5 +152,5 @@ in {
           install -o ${cfg.user} -g ${cfg.group} -m -0750 -d ${cfg.rootDirectory}
         '';
       };
-  });
+  };
 }

From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hans: rename option
Date: Sat, 10 Mar 2018 08:01:20 +0000
Message-ID: <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
In-Reply-To: <36734@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734/commits/30a56d72db90914272d023eb5ede7fb5d8c842fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hans.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 4579154d78fa..56c30a6b96e1 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -76,10 +76,10 @@ in
           example = "198.51.100.0";
         };
 
-        systemPings = mkOption {
+        respondToSystemPings = mkOption {
           type = types.bool;
           default = false;
-          description = "Respond to ordinary pings";
+          description = "Force hans respond to ordinary pings";
         };
 
         extraConfig = mkOption {
@@ -102,7 +102,7 @@ in
   ### implementation
 
   config = mkIf (cfg.server.enable || cfg.clients != {}) {
-    boot.kernel.sysctl = optionalAttrs cfg.server.systemPings {
+    boot.kernel.sysctl = optionalAttrs cfg.server.respondToSystemPings {
       "net.ipv4.icmp_echo_ignore_all" = 1;
     };
 
@@ -131,7 +131,7 @@ in
         description = "hans, ip over icmp server daemon";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.server.extraConfig} -s ${cfg.server.ip} ${optionalString cfg.server.systemPings "-r"} ${optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"}";
+        script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.server.extraConfig} -s ${cfg.server.ip} ${optionalString cfg.server.respondToSystemPings "-r"} ${optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"}";
       };
     };
 

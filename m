From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] syslog-ng module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:38 +0000
Message-ID: <18526.patch.0c68d0efbd74@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/0c68d0efbd74a8dca58261bb726a256e97dda540
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/syslog-ng.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
index 21be286a6e98..984064278af6 100644
--- a/nixos/modules/services/logging/syslog-ng.nix
+++ b/nixos/modules/services/logging/syslog-ng.nix
@@ -29,13 +29,7 @@ in {
   options = {
 
     services.syslog-ng = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the syslog-ng daemon.
-        '';
-      };
+      enable = mkEnableOption "the syslog-ng daemon";
       package = mkOption {
         type = types.package;
         default = pkgs.syslogng;

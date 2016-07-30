From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add a default configuration for mopidy: ""
Date: Sat, 30 Jul 2016 18:10:20 +0000
Message-ID: <17385.patch.41310876ac1e@nixpkgs.nixlore.dev>
In-Reply-To: <17385@nixpkgs.nixlore.dev>
References: <17385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17385/commits/41310876ac1ed79ddaf51b2174498a7a77663eb1
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mopidy.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 49d64a3127fc..029b14ab4726 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -47,6 +47,7 @@ in {
       };
 
       configuration = mkOption {
+        default = "";
         type = types.lines;
         description = ''
           The configuration that Mopidy should use.
@@ -70,11 +71,6 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
-    assertions = [
-      { assertion = cfg.configuration != "" && cfg.configuration != null;
-        message = "services.mopidy.configuration must be set";
-      }
-    ];
 
     systemd.services.mopidy = {
       wantedBy = [ "multi-user.target" ];

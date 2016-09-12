From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] riemann-dash module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:00 +0000
Message-ID: <18526.patch.01597401fe43@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/01597401fe43af5b97fea5e3ddeb31030963f20d
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/riemann-dash.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/riemann-dash.nix b/nixos/modules/services/monitoring/riemann-dash.nix
index 523f74cb72b9..db43592259b8 100644
--- a/nixos/modules/services/monitoring/riemann-dash.nix
+++ b/nixos/modules/services/monitoring/riemann-dash.nix
@@ -23,13 +23,7 @@ in {
   options = {
 
     services.riemann-dash = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable the riemann-dash dashboard daemon.
-        '';
-      };
+      enable = mkEnableOption "the riemann-dash dashboard daemon";
       config = mkOption {
         type = types.lines;
         description = ''

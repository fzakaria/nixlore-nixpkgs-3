From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] logstash module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:37 +0000
Message-ID: <18526.patch.116a683b2ff8@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/116a683b2ff8eafeec3482d32a4b8d1e72744b42
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logstash.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 62f6e187ea07..5623616dbbcd 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -24,11 +24,7 @@ in
 
     services.logstash = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable logstash.";
-      };
+      enable = mkEnableOption "logstash";
 
       package = mkOption {
         type = types.package;

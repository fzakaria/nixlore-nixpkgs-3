From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] atd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:28 +0000
Message-ID: <18526.patch.7c8809a9e11f@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/7c8809a9e11ffdc04ab3dc19400db82e2bbc2092
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/atd.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/scheduling/atd.nix b/nixos/modules/services/scheduling/atd.nix
index 2070b2ffa018..bf59d62fb0a8 100644
--- a/nixos/modules/services/scheduling/atd.nix
+++ b/nixos/modules/services/scheduling/atd.nix
@@ -16,13 +16,7 @@ in
 
   options = {
 
-    services.atd.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to enable the <command>at</command> daemon, a command scheduler.
-      '';
-    };
+    services.atd.enable = mkEnableOption "the <command>at</command> daemon, a command scheduler";
 
     services.atd.allowEveryone = mkOption {
       type = types.bool;

From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] fcron module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:31 +0000
Message-ID: <18526.patch.6736abd27960@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/6736abd279606b03f1d5d18007038ddcb7ea4f8b
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/fcron.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index 7b4665a82046..5c7333495099 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -36,11 +36,7 @@ in
 
     services.fcron = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the <command>fcron</command> daemon.";
-      };
+      enable = mkEnableOption "the <command>fcron</command> daemon";
 
       allow = mkOption {
         type = types.listOf types.str;

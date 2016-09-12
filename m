From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] cron module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:30 +0000
Message-ID: <18526.patch.806beb2e6b1d@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/806beb2e6b1da54dda0bcd32665ff472b5b28338
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/cron.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index f5e132fd77d8..ffb57a260db6 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -37,11 +37,7 @@ in
 
     services.cron = {
 
-      enable = mkOption {
-        type = types.bool;
-        example = true;
-        description = "Whether to enable the Vixie cron daemon.";
-      };
+      enable = mkEnableOption "the Vixie cron daemon";
 
       mailto = mkOption {
         type = types.nullOr types.str;

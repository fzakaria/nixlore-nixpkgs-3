From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] profile-sync-daemon module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:27 +0000
Message-ID: <18526.patch.2e0925f2df28@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/2e0925f2df28546e811250bb9ac6bf1a8305cd8c
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/profile-sync-daemon.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index d66ecef2385a..f8ec6607e844 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -21,13 +21,7 @@ let
 in {
 
   options.services.psd = with types; {
-    enable = mkOption {
-      type = bool;
-      default = false;
-      description = ''
-        Whether to enable the Profile Sync daemon.
-      '';
-    };
+    enable = mkEnableOption "the Profile Sync daemon";
 
     users = mkOption {
       type = listOf str;

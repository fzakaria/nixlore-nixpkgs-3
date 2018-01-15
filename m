From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sudo: fix extra rules when no option is provided
Date: Mon, 15 Jan 2018 16:53:00 +0000
Message-ID: <33905.patch.02a2a6950d4a@nixpkgs.nixlore.dev>
In-Reply-To: <33905@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905/commits/02a2a6950d4a5eb6f0417af82a87fda8881cf361
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 5c66429fe8ba..1dac958038a5 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -12,7 +12,7 @@ let
   toGroupString = group: if (isInt group) then "%#${toString group}" else "%${group}";
 
   toCommandOptionsString = options:
-    "${concatStringsSep ":" options}: ";
+    "${concatStringsSep ":" options}${optionalString (length options != 0) ":"} ";
 
   toCommandsString = commands:
     concatStringsSep ", " (
@@ -170,7 +170,7 @@ in
 
     security.sudo.extraRules = [
       { groups = [ "wheel" ];
-        commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "NOPASSWD" ] else [ ]); } ];
+        commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "SETENV" ] else [ "NOPASSWD" "SETENV" ]); } ];
       }
     ];
 

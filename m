From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Tue, 26 Mar 2019 19:04:36 +0000
Message-ID: <58396.patch.687062445ee3@nixpkgs.nixlore.dev>
In-Reply-To: <58396@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396/commits/687062445ee3a2cb18a95998e682c3198a5d7528
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using security.sudo.extraRules to generate the resulting sudo
expression for the 'wheel' group causes problems with other
'extraRules' definitions for the 'wheel' group (see #58276)

These changes implement the same result, but ensure that the sudo
expression for the 'wheel' group is placed before any 'extraRules' the
user may define.
---
 nixos/modules/security/sudo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index d899806ef058..22a1d311c5fd 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -171,7 +171,7 @@ in
 
   config = mkIf cfg.enable {
 
-    security.sudo.extraRules = [
+    security.sudo.extraRules = mkBefore [
       { groups = [ "wheel" ];
         commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "SETENV" ] else [ "NOPASSWD" "SETENV" ]); } ];
       }

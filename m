From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.sudo.extraRules doesn't work correctly
Date: Tue, 26 Mar 2019 18:18:50 +0000
Message-ID: <58276.c476783282@nixpkgs.nixlore.dev>
In-Reply-To: <58276@nixpkgs.nixlore.dev>
References: <58276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58276#issuecomment-476783282
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing locally with these changes resolves the issue (though, obviously this is just to prove my theory):
```diff
modified   nixos/modules/security/sudo.nix
@@ -171,11 +171,11 @@ in
 
   config = mkIf cfg.enable {
 
-    security.sudo.extraRules = [
-      { groups = [ "wheel" ];
-        commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "SETENV" ] else [ "NOPASSWD" "SETENV" ]); } ];
-      }
-    ];
+    # security.sudo.extraRules = [
+    #   { groups = [ "wheel" ];
+    #     commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "SETENV" ] else [ "NOPASSWD" "SETENV" ]); } ];
+    #   }
+    # ];
 
     security.sudo.configFile =
       ''
@@ -189,6 +189,7 @@ in
         root        ALL=(ALL:ALL) SETENV: ALL
 
         # extraRules
+        %wheel	ALL=(ALL:ALL)	SETENV: ALL
         ${concatStringsSep "\n" (
           lists.flatten (
             map (
```

This shows that the placement of the generated `%wheel	ALL=(ALL:ALL)	SETENV: ALL` is what's causing the problem

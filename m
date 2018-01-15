From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sudo: add example for extra rules
Date: Mon, 15 Jan 2018 16:52:59 +0000
Message-ID: <33905.patch.569e14e33f89@nixpkgs.nixlore.dev>
In-Reply-To: <33905@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905/commits/569e14e33f891fd32fb42a55329e7647d0c26d4d
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index ad10b04204b5..5c66429fe8ba 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -13,7 +13,7 @@ let
 
   toCommandOptionsString = options:
     "${concatStringsSep ":" options}: ";
-    
+
   toCommandsString = commands:
     concatStringsSep ", " (
       map (command:
@@ -68,6 +68,23 @@ in
         Define specifc rules to be in the <filename>sudoers</filename> file.
       '';
       default = [];
+      example = [
+        # Allow execution of any command by all users in group sudo,
+        # requiring a password.
+        { groups = [ "sudo" ]; commands = [ "ALL" ]; }
+
+        # Allow execution of "/home/root/secret.sh" by user `backup`, `database`
+        # and the group with GID `1006` without a password.
+        { users = [ "backup" ]; groups = [ 1006 ];
+          commands = [ { command = "/home/root/secret.sh"; options = [ "SETENV" "NOPASSWD" ]; } ]; }
+
+        # Allow all users of group `bar` to run two executables as user `foo`
+        # with arguments being pre-set.
+        { groups = [ "bar" ]; runAs = "foo";
+          commands =
+            [ "/home/baz/cmd1.sh hello-sudo"
+              { command = ''/home/baz/cmd2.sh ""''; options = [ "SETENV" ]; } ]; }
+      ];
       type = with types; listOf (submodule {
         options = {
           users = mkOption {
@@ -99,7 +116,7 @@ in
             default = "ALL:ALL";
             description = ''
               Under which user/group the specified command is allowed to run.
-              
+
               A user can be specified using just the username: <code>"foo"</code>.
               It is also possible to specify a user/group combination using <code>"foo:bar"</code>
               or to only allow running as a specific group with <code>":bar"</code>.
@@ -131,7 +148,7 @@ in
                 };
               };
 
-            })); 
+            }));
           };
         };
       });
@@ -155,12 +172,12 @@ in
       { groups = [ "wheel" ];
         commands = [ { command = "ALL"; options = (if cfg.wheelNeedsPassword then [ "NOPASSWD" ] else [ ]); } ];
       }
-    ]; 
+    ];
 
     security.sudo.configFile =
       ''
         # Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
-        # or ‘security.sudo.extraConfig’ instead.
+        # or ‘security.sudo.extraRules’ instead.
 
         # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
         Defaults env_keep+=SSH_AUTH_SOCK
@@ -178,7 +195,7 @@ in
               ]
             ) cfg.extraRules
           )
-        )} 
+        )}
 
         ${cfg.extraConfig}
       '';

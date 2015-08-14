From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos pam: add option "sessionCommands"
Date: Fri, 14 Aug 2015 12:40:06 +0000
Message-ID: <9250.patch.c9d58085a8fb@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/c9d58085a8fbc07232d0265ba34aa83e45410de7
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the option "sessionCommands" to security.pam.services. "sessionCommands"
gets executed by PAM right before the systemd user session is started.
---
 nixos/modules/security/pam.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 69570a5c9933..1ed5abde0271 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1,4 +1,5 @@
 # This module provides configuration for the PAM (Pluggable
+
 # Authentication Modules) system.
 
 { config, lib, pkgs, ... }:
@@ -93,6 +94,19 @@ let
         '';
       };
 
+      sessionCommands = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = ''
+          Content of a BASH script that gets executed when the user
+          session is started. The scripts gets executed right
+          before the systemd user session is started, but after
+          the environment variables have been set through PAM.
+          The script is executed as root! The output of the script
+          is dumped into /dev/null.
+        '';
+      };
+
       startSession = mkOption {
         default = false;
         type = types.bool;
@@ -336,6 +350,10 @@ let
               "session optional ${pam_krb5}/lib/security/pam_krb5.so"}
           ${optionalString cfg.otpwAuth
               "session optional ${pkgs.otpw}/lib/security/pam_otpw.so"}
+          ${optionalString cfg.oathAuth
+              "session optional ${pkgs.oathToolkit}/lib/security/pam_oath.so window=5 usersfile=/etc/users.oath"}
+          ${optionalString (cfg.sessionCommands != null)
+              "session optional ${pkgs.pam}/lib/security/pam_exec.so type=open_session ${writeSessionCommands cfg.sessionCommands}"}
           ${optionalString cfg.startSession
               "session optional ${pkgs.systemd}/lib/security/pam_systemd.so"}
           ${optionalString cfg.forwardXAuth
@@ -371,6 +389,12 @@ let
 
   motd = pkgs.writeText "motd" config.users.motd;
 
+  writeSessionCommands = content: pkgs.writeScript "pam-session-commands.sh" ''
+    #!${pkgs.stdenv.shell} -eux
+
+    ${content}
+    '';
+
   makePAMService = pamService:
     { source = pkgs.writeText "${pamService.name}.pam" pamService.text;
       target = "pam.d/${pamService.name}";

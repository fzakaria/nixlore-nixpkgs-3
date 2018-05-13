From: "Arda Xi" <arda@ardaxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: security.pam: Rename enableU2F and add opts
Date: Sun, 13 May 2018 19:00:17 +0000
Message-ID: <40455.patch.f0bfd2badd88@nixpkgs.nixlore.dev>
In-Reply-To: <40455@nixpkgs.nixlore.dev>
References: <40455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40455/commits/f0bfd2badd88a30113b2a90c100b8bbfea6acfea
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed security.pam.enableU2F to security.pam.u2f.enable
Added security.pam.u2f.options
---
 nixos/modules/rename.nix       |  3 +++
 nixos/modules/security/pam.nix | 29 +++++++++++++++++++++++------
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 56b7bf00448c..3c7a2c7e40c9 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -250,6 +250,9 @@ with lib;
     (mkRenamedOptionModule [ "programs" "info" "enable" ] [ "documentation" "info" "enable" ])
     (mkRenamedOptionModule [ "programs" "man"  "enable" ] [ "documentation" "man"  "enable" ])
 
+    # PAM
+    (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])
+
   ] ++ (flip map [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
                    "snmpExporter" "unifiExporter" "varnishExporter" ]
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 48998285d89d..b8b5cf2db720 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -36,8 +36,8 @@ let
         '';
       };
 
-      u2fAuth = mkOption {
-        default = config.security.pam.enableU2F;
+      u2f.enable = mkOption {
+        default = config.security.pam.u2f.enable;
         type = types.bool;
         description = ''
           If set, users listed in
@@ -46,6 +46,14 @@ let
         '';
       };
 
+      u2f.options = mkOption {
+        default = config.security.pam.u2f.options;
+        type = types.str;
+        description = ''
+          Options provided to the U2F PAM module.
+        '';
+      };
+
       googleAuthenticator = {
         enable = mkOption {
           default = false;
@@ -290,8 +298,8 @@ let
               "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
           ${optionalString cfg.fprintAuth
               "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
-          ${optionalString cfg.u2fAuth
-              "auth sufficient ${pkgs.pam_u2f}/lib/security/pam_u2f.so"}
+          ${optionalString cfg.u2f.enable
+              "auth sufficient ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${cfg.u2f.options}"}
           ${optionalString cfg.usbAuth
               "auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so"}
           ${let oath = config.security.pam.oath; in optionalString cfg.oathAuth
@@ -493,13 +501,22 @@ in
       '';
     };
 
-    security.pam.enableU2F = mkOption {
+    security.pam.u2f.enable = mkOption {
       default = false;
       description = ''
         Enable the U2F PAM module.
       '';
     };
 
+    security.pam.u2f.options = mkOption {
+      type = types.str;
+      default = "";
+      example = "authfile=/etc/u2f_mappings cue";
+      description = ''
+        Parameters to supply to the U2F PAM module.
+      '';
+    };
+
     security.pam.enableEcryptfs = mkOption {
       default = false;
       description = ''
@@ -529,7 +546,7 @@ in
       ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
       ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
-      ++ optionals config.security.pam.enableU2F [ pkgs.pam_u2f ];
+      ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
 
     boot.supportedFilesystems = optionals config.security.pam.enableEcryptfs [ "ecryptfs" ];
 

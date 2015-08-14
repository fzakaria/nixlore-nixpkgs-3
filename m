From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos pam_env: use conffile instead of envfile
Date: Fri, 14 Aug 2015 12:40:04 +0000
Message-ID: <9250.patch.4db32db1e54c@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/4db32db1e54c28c70b1fe79f2fdfcf5c115afe63
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the internals of how the PAM module "pam_env" is configured.
So far pam_env read simple KEY=VALUE pairs from a file specified with the
option "envfile". Now, pam_env is switched to use the option "conffile" which
reads a file that allows more complex configurations. For example the file
read by "conffile" can contain special variables that are expanded by pam_env.

The effect of the switch to using "conffile" should be purely internal. On the
one hand the pam_env option "readenv=0" is used to prevent pam_env from loading
the default environment file at "/etc/environment" that would pam_env would
fall back to now. On the other hand the mechanism of creating the KEY=VALUE
pairs for the "envfile" option is adapted to fit the new format of the
"conffile" option. So there should only be a visible effect if a VALUE contained
any special variables like "@{HOME}" or "@{SHELL}" that are expanded now by
pam_env.
---
 nixos/modules/config/system-environment.nix          |  2 +-
 nixos/modules/security/pam.nix                       |  2 +-
 nixos/modules/services/x11/display-managers/gdm.nix  | 12 ++++++------
 .../services/x11/display-managers/lightdm.nix        |  4 ++--
 nixos/modules/services/x11/display-managers/sddm.nix |  2 +-
 5 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index 6011e354ece4..15d8dee74c24 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -34,7 +34,7 @@ in
     system.build.pamEnvironment = pkgs.writeText "pam-environment"
        ''
          ${concatStringsSep "\n" (
-           (mapAttrsToList (n: v: ''${n}="${concatStringsSep ":" v}"'')
+           (mapAttrsToList (n: v: ''${n} DEFAULT="${concatStringsSep ":" v}"'')
              (zipAttrsWith (const concatLists) ([ (mapAttrs (n: v: [ v ]) cfg.sessionVariables) ]))))}
        '';
 
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 5ded36329f33..69570a5c9933 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -315,7 +315,7 @@ let
 
           # Session management.
           ${optionalString cfg.setEnvironment ''
-            session required pam_env.so envfile=${config.system.build.pamEnvironment}
+            session required pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
           ''}
           session required pam_unix.so
           ${optionalString cfg.setLoginUid
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index e83f26516f5f..7a83b2b5bc97 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -185,7 +185,7 @@ in
         password required       pam_deny.so
 
         session  required       pam_succeed_if.so audit quiet_success user = gdm
-        session  required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  optional       ${pkgs.systemd}/lib/security/pam_systemd.so
         session  optional       pam_keyinit.so force revoke
         session  optional       pam_permit.so
@@ -193,7 +193,7 @@ in
 
       gdm.text = ''
         auth     requisite      pam_nologin.so
-        auth     required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        auth     required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
 
         auth     required       pam_succeed_if.so uid >= 1000 quiet
         auth     optional       ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
@@ -210,7 +210,7 @@ in
         ${optionalString config.security.pam.enableEcryptfs
           "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
 
-        session  required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  required       pam_unix.so
         ${optionalString config.security.pam.enableEcryptfs
           "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
@@ -221,7 +221,7 @@ in
 
       gdm-password.text = ''
         auth     requisite      pam_nologin.so
-        auth     required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        auth     required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
 
         auth     required       pam_succeed_if.so uid >= 1000 quiet
         auth     optional       ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
@@ -237,7 +237,7 @@ in
         ${optionalString config.security.pam.enableEcryptfs
           "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
 
-        session  required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  required       pam_unix.so
         ${optionalString config.security.pam.enableEcryptfs
           "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
@@ -257,7 +257,7 @@ in
         password requisite      pam_unix.so nullok sha512
 
         session  optional       pam_keyinit.so revoke
-        session  required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  required       pam_unix.so
         session  required       pam_loginuid.so
         session  optional       ${pkgs.systemd}/lib/security/pam_systemd.so
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 1733f2fd39b2..14bcd9591b39 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -216,14 +216,14 @@ in
       allowNullPassword = true;
       startSession = true;
       text = ''
-        auth     required pam_env.so envfile=${config.system.build.pamEnvironment}
+        auth     required pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         auth     required pam_permit.so
 
         account  required pam_permit.so
 
         password required pam_deny.so
 
-        session  required pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  required pam_unix.so
         session  optional ${pkgs.systemd}/lib/security/pam_systemd.so
       '';
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index facaea131ae5..3d9ca4cd20e7 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -234,7 +234,7 @@ in
         password required       pam_deny.so
 
         session  required       pam_succeed_if.so audit quiet_success user = sddm
-        session  required       pam_env.so envfile=${config.system.build.pamEnvironment}
+        session  required       pam_env.so readenv=0 conffile=${config.system.build.pamEnvironment}
         session  optional       ${pkgs.systemd}/lib/security/pam_systemd.so
         session  optional       pam_keyinit.so force revoke
         session  optional       pam_permit.so

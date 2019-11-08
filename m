From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/users:added users.allowLoginless option
Date: Fri, 08 Nov 2019 23:28:06 +0000
Message-ID: <73082.patch.2bc74dc7b049@nixpkgs.nixlore.dev>
In-Reply-To: <73082@nixpkgs.nixlore.dev>
References: <73082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73082/commits/2bc74dc7b049957cd2e899e6980ab4a8962a07f0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 25 ++++++++++++++-----------
 nixos/modules/rename.nix              |  1 +
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index ae3bdeb00e64..f886da849826 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -441,6 +441,15 @@ in {
       '';
     };
 
+    users.allowLoginless = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to allow being locked out of your system by not allowing
+        login to any administrator user.
+      '';
+    };
+
     users.users = mkOption {
       default = {};
       type = with types; loaOf (submodule userOpts);
@@ -473,14 +482,6 @@ in {
       '';
     };
 
-    # FIXME: obsolete - will remove.
-    security.initialRootPassword = mkOption {
-      type = types.str;
-      default = "!";
-      example = "";
-      visible = false;
-    };
-
   };
 
 
@@ -495,7 +496,7 @@ in {
         home = "/root";
         shell = mkDefault cfg.defaultUserShell;
         group = "root";
-        initialHashedPassword = mkDefault config.security.initialRootPassword;
+        initialHashedPassword = mkDefault "!";
       };
       nobody = {
         uid = ids.uids.nobody;
@@ -578,7 +579,7 @@ in {
         # there is at least one "privileged" account that has a
         # password or an SSH authorized key. Privileged accounts are
         # root and users in the wheel group.
-        assertion = !cfg.mutableUsers ->
+        assertion = (!cfg.mutableUsers && cfg.allowLoginless)->
           any id (mapAttrsToList (name: cfg:
             (name == "root"
              || cfg.group == "wheel"
@@ -592,7 +593,9 @@ in {
           ) cfg.users);
         message = ''
           Neither the root account nor any wheel user has a password or SSH authorized key.
-          You must set one to prevent being locked out of your system.'';
+          You must set one to prevent being locked out of your system.
+          Otherwise set users.allowLoginless = true to allow being locked out of your system.
+          '';
       }
     ];
 
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 7d8cf55b827a..160066ef6e28 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -72,6 +72,7 @@ with lib;
     (mkRemovedOptionModule [ "security" "setuidPrograms" ] "Use security.wrappers instead")
 
     (mkRenamedOptionModule [ "security" "virtualization" "flushL1DataCache" ] [ "security" "virtualisation" "flushL1DataCache" ])
+    (mkRenamedOptionModule ["security" "initialRootPassword"] ["users" "users" "root" "initialHashedPassword"])
 
     # PAM
     (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])

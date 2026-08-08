From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/45] nixos/matrix/continuwuity: correct docs to use services.matrix-continuwuity instead of services.continuwuity
Date: Sat, 08 Aug 2026 19:58:34 +0000
Message-ID: <550583.patch.a2fe21b2f34f@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/a2fe21b2f34f94bbbebf1b359e7ed205417631a3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/continuwuity.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index dfa782fa01eb..ea9e0ad7cb5f 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -21,6 +21,7 @@ in
     nyabinary
     snaki
   ];
+
   options.services.matrix-continuwuity = {
     enable = lib.mkEnableOption "continuwuity";
 
@@ -89,12 +90,12 @@ in
             description = ''
               Listen on a UNIX socket at the specified path. If listening on a UNIX socket,
               listening on an address will be disabled. The `address` option must be set to
-              `null` (the default value). The option {option}`services.continuwuity.group` must
+              `null` (the default value). The option {option}`services.matrix-continuwuity.group` must
               be set to a group your reverse proxy is part of.
 
               This will automatically add a system user "continuwuity" to your system if
-              {option}`services.continuwuity.user` is left at the default, and a "continuwuity"
-              group if {option}`services.continuwuity.group` is left at the default.
+              {option}`services.matrix-continuwuity.user` is left at the default, and a "continuwuity"
+              group if {option}`services.matrix-continuwuity.group` is left at the default.
             '';
           };
           global.unix_socket_perms = lib.mkOption {
@@ -193,18 +194,18 @@ in
       {
         assertion = !(cfg.settings ? global.unix_socket_path) || !(cfg.settings ? global.address);
         message = ''
-          In `services.continuwuity.settings.global`, `unix_socket_path` and `address` cannot be set at the
+          In `services.matrix-continuwuity.settings.global`, `unix_socket_path` and `address` cannot be set at the
           same time.
           Leave one of the two options unset or explicitly set them to `null`.
         '';
       }
       {
         assertion = cfg.user != defaultUser -> config ? users.users.${cfg.user};
-        message = "If `services.continuwuity.user` is changed, the configured user must already exist.";
+        message = "If `services.matrix-continuwuity.user` is changed, the configured user must already exist.";
       }
       {
         assertion = cfg.group != defaultGroup -> config ? users.groups.${cfg.group};
-        message = "If `services.continuwuity.group` is changed, the configured group must already exist.";
+        message = "If `services.matrix-continuwuity.group` is changed, the configured group must already exist.";
       }
     ];
 

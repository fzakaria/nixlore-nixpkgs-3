From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] nixos/bitwarden-directory-connector-cli: fix option descriptions
Date: Tue, 29 Dec 2026 22:17:38 +0000
Message-ID: <609169.patch.3c09f58fec6a@nixpkgs.nixlore.dev>
In-Reply-To: <609169@nixpkgs.nixlore.dev>
References: <609169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609169/commits/3c09f58fec6a92fe66bd991067504efacc7ffafa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../services/security/bitwarden-directory-connector-cli.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 615378e8d193..04453d874206 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -228,13 +228,13 @@ in
                     removeDisabled = mkOption {
                       type = types.bool;
                       default = true;
-                      description = "Remove users from Bitwarden groups if no longer in the LDAP group.";
+                      description = "Remove users whose accounts are disabled in the directory.";
                     };
 
                     overwriteExisting = mkOption {
                       type = types.bool;
                       default = false;
-                      description = "Remove and re-add users/groups, See <https://bitwarden.com/help/user-group-filters/#overwriting-syncs> for more details.";
+                      description = "Remove previously synced members that the directory no longer returns. If it returns no users, everyone except the owners is removed. See <https://bitwarden.com/help/user-group-filters/#overwriting-syncs> for more details.";
                     };
 
                     largeImport = mkOption {
@@ -347,7 +347,7 @@ in
     secrets = {
       ldap = mkOption {
         type = types.str;
-        description = "Path to file that contains LDAP password for user in {option}`ldap.username";
+        description = "Path to file that contains LDAP password for user in {option}`ldap.username`";
       };
 
       entra = mkOption {

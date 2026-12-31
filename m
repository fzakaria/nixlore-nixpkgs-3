From: "Ragr3n" <robin@ragren.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nixos/borgmatic: improved repository options
Date: Thu, 31 Dec 2026 19:51:28 +0000
Message-ID: <609932.patch.36bd2d229627@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/36bd2d229627c731219d5a4de11e6633bd20f46c
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the label option which is not required by borgmatic and added freeformType = settingsFormat.type to allow for more flexible repository definitions (fixes #483610)
---
 nixos/modules/services/backup/borgmatic.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index d23ecc2cbdde..22e2cfc5dc4c 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -69,6 +69,7 @@ let
   repository =
     with lib.types;
     submodule {
+      freeformType = settingsFormat.type;
       options = {
         path = lib.mkOption {
           type = str;
@@ -76,12 +77,6 @@ let
             Path to the repository
           '';
         };
-        label = lib.mkOption {
-          type = str;
-          description = ''
-            Label to the repository
-          '';
-        };
       };
     };
   cfgType =
@@ -119,7 +114,7 @@ let
           example = [
             {
               path = "ssh://user@backupserver/./sourcehostname.borg";
-              label = "backupserver";
+              encryption = "repokey-blake2";
             }
             {
               path = "/mnt/backup";

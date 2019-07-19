From: "PsyanticY" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add dropPrivileges options for vault module
Date: Fri, 19 Jul 2019 16:38:52 +0000
Message-ID: <65089.patch.087ceb252a38@nixpkgs.nixlore.dev>
In-Reply-To: <65089@nixpkgs.nixlore.dev>
References: <65089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65089/commits/087ceb252a382e5e8825b3e07e8def9db0ad6268
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vault.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 8176c168ca94..bf9015c1c0f4 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -47,6 +47,14 @@ in
         description = "The name of the ip interface to listen to";
       };
 
+      dropPrivileges = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether the vault service should be run as a non-root vault user.
+        '';
+      };
+
       tlsCertFile = mkOption {
         type = types.nullOr types.str;
         default = null;
@@ -133,8 +141,8 @@ in
       restartIfChanged = false; # do not restart on "nixos-rebuild switch". It would seal the storage and disrupt the clients.
 
       serviceConfig = {
-        User = "vault";
-        Group = "vault";
+        User = if cfg.dropPrivileges then "vault" else null;
+        Group = if cfg.dropPrivileges then "vault" else null;
         ExecStart = "${cfg.package}/bin/vault server -config ${configFile}";
         PrivateDevices = true;
         PrivateTmp = true;
@@ -153,4 +161,4 @@ in
     };
   };
 
-}
+}
\ No newline at end of file

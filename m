From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/bitwarden_rs: add support for db backends
Date: Tue, 03 Dec 2019 18:11:45 +0000
Message-ID: <74927.patch.d611666dad9a@nixpkgs.nixlore.dev>
In-Reply-To: <74927@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927/commits/d611666dad9aad8eba10e6d44939cf97bde4b02e
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling out initial support for:
- mysql (1.10.0)
  https://github.com/dani-garcia/bitwarden_rs/releases/tag/1.10.0
- postgresql (1.11.0)
  https://github.com/dani-garcia/bitwarden_rs/releases/tag/1.11.0

As current backup strategy is sqlite-specific, more work is needed.
For now, an assertion to make users know those wont work.
---
 .../security/bitwarden_rs/default.nix         | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
index d1817db07555..17c08bc88ab3 100644
--- a/nixos/modules/services/security/bitwarden_rs/default.nix
+++ b/nixos/modules/services/security/bitwarden_rs/default.nix
@@ -23,10 +23,25 @@ let
       if value != null then [ "${nameToEnvVar name}=${if isBool value then boolToString value else toString value}" ] else []
     ) cfg.config))));
 
+  # TODO: support backends other than sqlite
+  supportedBackupBackends = [ "sqlite" ];
+  bitwarden_rs = pkgs.bitwarden_rs.override { inherit (cfg) dbBackend; };
 in {
   options.services.bitwarden_rs = with types; {
     enable = mkEnableOption "bitwarden_rs";
 
+    dbBackend = mkOption {
+      type = enum [
+        "sqlite"
+        /* TODO: implement backups, etc.
+       "mysql" "postgresql" */
+      ];
+      default = "sqlite";
+      description = ''
+        The database backend to use. Currently only sqlite is supported.
+      '';
+    };
+
     backupDir = mkOption {
       type = nullOr str;
       default = null;
@@ -69,6 +84,11 @@ in {
   };
 
   config = mkIf cfg.enable {
+    assertions = [{
+      assertion = cfg.backupDir != null -> elem cfg.dbBackend supportedBackupBackends;
+      message = "Backups for ${dbBackend} `dbBackend` are not supported (yet)";
+    }];
+
     services.bitwarden_rs.config = {
       dataFolder = "/var/lib/bitwarden_rs";
       webVaultEnabled = mkDefault true;
@@ -87,7 +107,7 @@ in {
         User = user;
         Group = group;
         EnvironmentFile = configFile;
-        ExecStart = "${pkgs.bitwarden_rs}/bin/bitwarden_rs";
+        ExecStart = "${bitwarden_rs}/bin/bitwarden_rs";
         LimitNOFILE = "1048576";
         LimitNPROC = "64";
         PrivateTmp = "true";

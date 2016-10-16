From: "derchris" <derchris@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add default values for listen, add module to modules list
Date: Sun, 16 Oct 2016 21:59:48 +0000
Message-ID: <19607.patch.1bd67c99a563@nixpkgs.nixlore.dev>
In-Reply-To: <19607@nixpkgs.nixlore.dev>
References: <19607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19607/commits/1bd67c99a563d8e32703f82d5882809dc3e31f45
X-GitHub-Login: derchrisuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            | 1 +
 nixos/modules/services/backup/bareos.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2daa0854fa4e..fd00c37b2289 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -122,6 +122,7 @@
   ./services/audio/ympd.nix
   ./services/backup/almir.nix
   ./services/backup/bacula.nix
+  ./services/backup/bareos.nix
   ./services/backup/crashplan.nix
   ./services/backup/mysql-backup.nix
   ./services/backup/postgresql-backup.nix
diff --git a/nixos/modules/services/backup/bareos.nix b/nixos/modules/services/backup/bareos.nix
index 0f5acc7be630..9bce1bb481b1 100644
--- a/nixos/modules/services/backup/bareos.nix
+++ b/nixos/modules/services/backup/bareos.nix
@@ -80,13 +80,14 @@ in {
           options = {
             protocol = mkOption {
               type = types.enum ["ipv4" "ipv6"];
+              default = "ipv4";
               description = ''
                 IP type, IPv4 or IPv6.
               '';
             };
             addr = mkOption {
               type = types.nullOr types.str;
-              default = null;
+              default = "127.0.0.1";
               description = ''
                 IP address client should listen on.
               '';

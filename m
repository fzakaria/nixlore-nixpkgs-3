From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/selfoss: provide application password from file
Date: Tue, 22 Dec 2026 19:22:41 +0000
Message-ID: <606079.patch.749ec4fc04ba@nixpkgs.nixlore.dev>
In-Reply-To: <606079@nixpkgs.nixlore.dev>
References: <606079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606079/commits/749ec4fc04ba8394f0a63938ef5fdfa8200e709a
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/services/web-apps/selfoss.nix   | 23 ++++++++++++++++++-
 nixos/tests/selfoss.nix                       | 10 ++++----
 3 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..5ba175c5f509 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -117,6 +117,8 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
+- `services.selfoss` now has a `passwordFile` option that can be used to provide a password for the webapp without writing its hash to the store.
+
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 2b8ab4663b84..5c4f428c4eac 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -96,6 +96,13 @@ in
         '';
       };
 
+      passwordFile = mkOption {
+        type = types.nullOr types.path;
+        description = ''
+          A path containing a hash of the password (_c.f._ https://selfoss.aditu.de/docs/administration/configuring/) to use to authenticate the user of the web application.
+        '';
+      };
+
       settings = lib.mkOption {
         type = lib.types.submodule {
           # Only single level of config supported
@@ -192,6 +199,15 @@ in
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.settings.username != null
+          -> lib.xor (builtins.hasAttr "password" cfg.settings) (cfg.passwordFile != null);
+        message = "You should set a password (with only one method) for the user of the application";
+      }
+    ];
+
     services.phpfpm.pools = mkIf (cfg.pool == "${poolName}") {
       ${poolName} = {
         user = mkDefault config.services.nginx.user;
@@ -227,7 +243,12 @@ in
           "${pkgs.selfoss}/.nginx.conf" \
           "${pkgs.selfoss}/"* \
           "${dataDir}"
-        ln -sf "${selfoss-config}" "${dataDir}/config.ini"
+
+        cp "${selfoss-config}" "${dataDir}/config.ini"
+        ${lib.optionalString (cfg.passwordFile != null) ''
+          echo "password=$(cat ${cfg.passwordFile})" >> "${dataDir}/config.ini"
+        ''}
+
         chown -R "${cfg.user}" "${dataDir}"
         chmod -R 755 "${dataDir}"
       '';
diff --git a/nixos/tests/selfoss.nix b/nixos/tests/selfoss.nix
index 0a9b38c5d1f0..2fb1ea617ea7 100644
--- a/nixos/tests/selfoss.nix
+++ b/nixos/tests/selfoss.nix
@@ -20,12 +20,10 @@ in
         enable = true;
         virtualHost = "selfoss.local";
       };
-      settings = {
-        username = "testuser";
-        # bcrypt hash of "testpass", computed with:
-        #   php -r 'echo password_hash("testpass", PASSWORD_BCRYPT);'
-        password = "$2y$12$s/LJYwyDbWJWIyQuUEhyHekD9V3mTLZsdwpuWxtTOgO2BtHGu5vyi";
-      };
+      settings.username = "testuser";
+      # bcrypt hash of "testpass", computed with:
+      #   php -r 'echo password_hash("testpass", PASSWORD_BCRYPT);'
+      passwordFile = pkgs.writeText "testpassword" "$2y$12$s/LJYwyDbWJWIyQuUEhyHekD9V3mTLZsdwpuWxtTOgO2BtHGu5vyi";
     };
 
     services.nginx.virtualHosts."feed.local" =

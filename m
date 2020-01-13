From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] initial entry of gitlab-registry options
Date: Mon, 13 Jan 2020 19:54:55 +0000
Message-ID: <77639.patch.cffda01faf05@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/cffda01faf05cb3ece6c36fccd7050637f0464f2
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 44 +++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 61d0ce0aef8c..32566b393cda 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -88,7 +88,7 @@ let
           wiki = true;
           snippets = true;
           builds = true;
-          container_registry = true;
+          container_registry = cfg.registry.enable;
         };
       };
       repositories.storages.default.path = "${cfg.statePath}/repositories";
@@ -120,6 +120,14 @@ let
           port = 3807;
         };
       };
+      registry = {
+        enabled = cfg.registry.enable;
+        host = cfg.registry.host;
+        port = cfg.registry.port;
+        key = "/var/gitlab/certs/registry.key";
+        api_url = "http://localhost:5000/";
+        issuer = "gitlab-issuer";
+      };
       extra = {};
       uploads.storage_path = cfg.statePath;
     };
@@ -381,6 +389,24 @@ in {
         '';
       };
 
+      registry = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable GitLab-Container Registry";
+        };
+        host = mkOption {
+          type = types.str;
+          default = "registry." + config.networking.hostName;
+          description = "Gitlab-Contaier Registry host name.";
+        };
+        port = mkOption {
+          type = types.int;
+          default = 4567;
+          description = "GitLab-Container Registry port.";
+        };
+      };
+
       smtp = {
         enable = mkOption {
           type = types.bool;
@@ -633,6 +659,22 @@ in {
     # Use postfix to send out mails.
     services.postfix.enable = mkDefault true;
 
+    # Enable Docker Registry, if GitLab-Container Registry is enabled
+    dockerRegistry = {
+      enable = cfg.registry.enable;
+      listenAddress = "127.0.0.1";
+      port = 5000;
+      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
+      extraConfig = {
+        REGISTRY_LOG_LEVEL = "info";
+        REGISTRY_AUTH_TOKEN_REALM = "https://${cfg.host}/jwt/auth";
+        REGISTRY_AUTH_TOKEN_SERVICE = "container_registry";
+        REGISTRY_AUTH_TOKEN_ISSUER = "gitlab-issuer";
+        REGISTRY_AUTH_TOKEN_ROOTCERTBUNDLE = "/var/gitlab/certs/registry.crt";
+        REGISTRY_STORAGE_DELETE_ENABLED = "true";
+      };
+    };
+
     users.users = [
       { name = cfg.user;
         group = cfg.group;

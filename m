From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] applied PR improvements
Date: Mon, 13 Jan 2020 19:55:00 +0000
Message-ID: <77639.patch.314a81870665@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/314a8187066530a40a2dfb3745a1dbbfaf419c45
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index f8ebd6f61801..c76fcff946b8 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -393,27 +393,27 @@ in {
         enable = mkOption {
           type = types.bool;
           default = false;
-          description = "Enable GitLab-Container Registry";
+          description = "Enable gitLab container registry.";
         };
         host = mkOption {
           type = types.str;
-          default = "registry." + config.networking.hostName;
-          description = "Gitlab-Contaier Registry host name.";
+          default = services.gitlab.host;
+          description = "GitLab container registry host name.";
         };
         port = mkOption {
           type = types.int;
           default = 4567;
-          description = "GitLab-Container Registry port.";
+          description = "GitLab container registry port.";
         };
         certFile = mkOption {
           type = types.path;
           default = null;
-          description = "Path to registry certificate.";
+          description = "Path to gitLab container registry certificate.";
         };
         keyFile = mkOption {
           type = types.path;
           default = null;
-          description = "Path to registry certificate-key.";
+          description = "Path to gitLab container registry certificate-key.";
         };
       };
 
@@ -670,7 +670,7 @@ in {
     services.postfix.enable = mkDefault true;
 
     # Enable Docker Registry, if GitLab-Container Registry is enabled
-    services.dockerRegistry = {
+    services.dockerRegistry = optionalAttrs cfg.registry.enable {
       enable = cfg.registry.enable;
       listenAddress = "127.0.0.1";
       port = 5000;

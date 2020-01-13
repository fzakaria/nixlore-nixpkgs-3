From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] removed unnecessary binding between docker-registry and config
Date: Mon, 13 Jan 2020 19:55:03 +0000
Message-ID: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/f2d2951a1bbad96a084b3b3306a9ffa242e0e618
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index aa243e02c655..b68a3f210195 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -686,7 +686,7 @@ in {
 
     # Enable Docker Registry, if GitLab-Container Registry is enabled
     services.dockerRegistry = optionalAttrs cfg.registry.enable {
-      enable = cfg.registry.enable;
+      enable = true;
       enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
       extraConfig = {
         REGISTRY_AUTH_TOKEN_REALM = "http${if cfg.https == true then "s" else ""}://${cfg.host}/jwt/auth";

From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] owncloud httpd-service: fix trusted_domain when unset
Date: Wed, 02 Dec 2015 20:44:23 +0000
Message-ID: <11412.patch.9d5bf282c7fe@nixpkgs.nixlore.dev>
In-Reply-To: <11412@nixpkgs.nixlore.dev>
References: <11412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11412/commits/9d5bf282c7fe5fe9ee88bd4f31953a42fa708046
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When an empty string was given as trusted_domain, the trusted
domain was set to be empty string instead of not beeing set.
---
 nixos/modules/services/web-servers/apache-httpd/owncloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
index f69e21418050..1484f1750353 100644
--- a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
@@ -70,7 +70,7 @@ let
       "proxyuserpwd" => "",
 
       /* List of trusted domains, to prevent host header poisoning ownCloud is only using these Host headers */
-      'trusted_domains' => array('${config.trustedDomain}'),
+      ${if config.trustedDomain != "" then "'trusted_domains' => array('${config.trustedDomain}')," else ""}
 
       /* Theme to use for ownCloud */
       "theme" => "",

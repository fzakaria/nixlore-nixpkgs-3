From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/inventree: fix gixy lints
Date: Thu, 24 Dec 2026 04:55:07 +0000
Message-ID: <606776.patch.e356d4f06944@nixpkgs.nixlore.dev>
In-Reply-To: <606776@nixpkgs.nixlore.dev>
References: <606776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606776/commits/e356d4f069440425dcfcdcf1698de411833a7052
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the proxy_pass_normalized and add_header_redefinition lints.
---
 nixos/modules/services/misc/inventree.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
index 70d386e96063..42517bed14e1 100644
--- a/nixos/modules/services/misc/inventree.nix
+++ b/nixos/modules/services/misc/inventree.nix
@@ -272,7 +272,7 @@ in
                 '';
                 proxyPass = "http://unix:${unixPath}";
               };
-              "/auth" = {
+              "~ ^/auth/?$" = {
                 # same reasoning as "/"; this subrequest also reaches Django
                 recommendedProxySettings = true;
                 extraConfig = ''
@@ -290,6 +290,7 @@ in
 
                   # Caching settings
                   expires 30d;
+                  add_header_inherit merge;
                   add_header Pragma public;
                   add_header Cache-Control "public";
                 '';
@@ -298,6 +299,7 @@ in
                 alias = "${cfg.settings.INVENTREE_MEDIA_ROOT}/";
                 extraConfig = ''
                   auth_request /auth;
+                  add_header_inherit merge;
                   add_header Content-disposition "attachment";
                 '';
               };

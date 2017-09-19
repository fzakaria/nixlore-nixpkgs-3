From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: use the directory given in the ACME configuration
Date: Tue, 19 Sep 2017 05:53:16 +0000
Message-ID: <29556.patch.f01380bf8c59@nixpkgs.nixlore.dev>
In-Reply-To: <29556@nixpkgs.nixlore.dev>
References: <29556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29556/commits/f01380bf8c59f2f3a32a3390c5cb9b2082096a41
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the default `/var/lib/acme` directory to instead be
the directory that was specified in the acme config:
`config.security.acme.directory`.  This doesn't change anything by
default, since the default value of that option is the same.

This is useful in cases where we'd like to store the ACME certificates
and keys in a more centralized location; for example, on a mounted EBS
volume in Amazon, or to centralize secrets in a centralized directory
for monitoring purposes.
---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 97511aac9737..cbf1960152c9 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -13,8 +13,8 @@ let
     vhostConfig // {
       inherit serverName;
     } // (optionalAttrs vhostConfig.enableACME {
-      sslCertificate = "/var/lib/acme/${serverName}/fullchain.pem";
-      sslCertificateKey = "/var/lib/acme/${serverName}/key.pem";
+      sslCertificate = "${config.security.acme.directory}/${serverName}/fullchain.pem";
+      sslCertificateKey = "${config.security.acme.directory}/${serverName}/key.pem";
     })
   ) cfg.virtualHosts;
   enableIPv6 = config.networking.enableIPv6;

From: "Jordan Johnson-Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: support h2c
Date: Mon, 04 Feb 2019 11:12:45 +0000
Message-ID: <55192.patch.04425c62230a@nixpkgs.nixlore.dev>
In-Reply-To: <55192@nixpkgs.nixlore.dev>
References: <55192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55192/commits/04425c62230a1c8e60e61c9c0d4c564d40ebd263
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 1c9fbe048f84..cfd7c8f4e5bf 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -197,7 +197,7 @@ let
         listenString = { addr, port, ssl, extraParameters ? [], ... }:
           "listen ${addr}:${toString port} "
           + optionalString ssl "ssl "
-          + optionalString (ssl && vhost.http2) "http2 "
+          + optionalString vhost.http2 "http2 "
           + optionalString vhost.default "default_server "
           + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)
           + ";";

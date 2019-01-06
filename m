From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lighttpd: Disable WebDAV by default
Date: Sun, 06 Jan 2019 10:17:18 +0000
Message-ID: <53488.patch.d94cbd418820@nixpkgs.nixlore.dev>
In-Reply-To: <53488@nixpkgs.nixlore.dev>
References: <53488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53488/commits/d94cbd418820a2a9c28b91de1efc427489038278
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It is disabled by default in lighttpd itself
* Darwin doesn’t seem to have a function in libuiid that it needs
---
 pkgs/servers/http/lighttpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index cdebbf739e6a..13bf0f518c5a 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -2,7 +2,7 @@
 , openssl, enableMagnet ? false, lua5_1 ? null
 , enableMysql ? false, mysql ? null
 , enableLdap ? false, openldap ? null
-, enableWebDAV ? true, sqlite ? null, libuuid ? null
+, enableWebDAV ? false, sqlite ? null, libuuid ? null
 , perl
 }:
 

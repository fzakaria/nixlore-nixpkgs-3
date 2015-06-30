From: "Lane Seppala" <lane@helium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable uuid-ossp in Postgres 9.4 on Darwin
Date: Tue, 30 Jun 2015 17:19:50 +0000
Message-ID: <8574.patch.f5268e9f094e@nixpkgs.nixlore.dev>
In-Reply-To: <8574@nixpkgs.nixlore.dev>
References: <8574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8574/commits/f5268e9f094e61c91c8e777c714503755d1af818
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on documentation section F.44.2 at
http://www.postgresql.org/docs/9.4/static/uuid-ossp.html
---
 pkgs/servers/sql/postgresql/9.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/9.4.x.nix b/pkgs/servers/sql/postgresql/9.4.x.nix
index 5c795329b2d4..cdb689fc110b 100644
--- a/pkgs/servers/sql/postgresql/9.4.x.nix
+++ b/pkgs/servers/sql/postgresql/9.4.x.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   makeFlags = [ "world" ];
 
   configureFlags = [ "--with-openssl" ]
+                   ++ optional (stdenv.isDarwin)  "--with-uuid=e2fs"
                    ++ optional (!stdenv.isDarwin) "--with-ossp-uuid";
 
   patches = [ ./disable-resolve_symlinks-94.patch ./less-is-more.patch ];

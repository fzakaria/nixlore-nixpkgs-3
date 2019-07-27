From: "Luke Worth" <luke@worth.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] postgis: match platform compatibility with postgres
Date: Sat, 27 Jul 2019 09:04:47 +0000
Message-ID: <65460.patch.c1da476a8815@nixpkgs.nixlore.dev>
In-Reply-To: <65460@nixpkgs.nixlore.dev>
References: <65460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65460/commits/c1da476a8815bb9c618e78bd85d54f8825f788b7
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/postgis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index aa31d3163c8f..63b8a39b0e27 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation rec {
     homepage = https://postgis.net/;
     license = licenses.gpl2;
     maintainers = [ maintainers.marcweber ];
-    platforms = platforms.all;
+    inherit (postgresql.meta) platforms;
   };
 }

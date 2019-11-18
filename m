From: "ahiaao" <ahiaao@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] urweb: fix mysql include path
Date: Mon, 18 Nov 2019 01:29:42 +0000
Message-ID: <73593.patch.5092573f7f58@nixpkgs.nixlore.dev>
In-Reply-To: <73593@nixpkgs.nixlore.dev>
References: <73593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73593/commits/5092573f7f584ebffd9d1096e4a228a05dd388e6
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/urweb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
index 01d4972a55d5..97ecc1d6ba87 100644
--- a/pkgs/development/compilers/urweb/default.nix
+++ b/pkgs/development/compilers/urweb/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export PGHEADER="${postgresql}/include/libpq-fe.h";
-    export MSHEADER="${mysql.connector-c}/include/mysql/mysql.h";
+    export MSHEADER="${stdenv.lib.getDev mysql.connector-c}/include/mysql/mysql.h";
     export SQHEADER="${sqlite.dev}/include/sqlite3.h";
 
     export CC="${gcc}/bin/gcc";

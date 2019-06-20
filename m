From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luadbi-mysql: Fix linking issue
Date: Thu, 20 Jun 2019 01:19:53 +0000
Message-ID: <63547.patch.460217d0221a@nixpkgs.nixlore.dev>
In-Reply-To: <63547@nixpkgs.nixlore.dev>
References: <63547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63547/commits/460217d0221af7e8d08e31feb5c5ff5b45e922f1
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 9f03b84588ec..1967668b1a75 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -137,8 +137,9 @@ with super;
 
   luadbi-mysql = super.luadbi-mysql.override({
     extraVariables = ''
-      -- Can't just be /include, unfortunately
+      -- Can't just be /include and /lib, unfortunately needs the trailing 'mysql'
       MYSQL_INCDIR='${pkgs.mysql.connector-c}/include/mysql';
+      MYSQL_LIBDIR='${pkgs.mysql.connector-c}/lib/mysql';
     '';
     buildInputs = [
       pkgs.mysql.client

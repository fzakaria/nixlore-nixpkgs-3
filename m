From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] mariadb-connector-c: enable default v3.1
Date: Sun, 21 Jul 2019 12:44:25 +0000
Message-ID: <65222.patch.9f8c04684989@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222/commits/9f8c046849890ccc445f69b643f53874fa60b606
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c51a19e6e00..06ca60b316e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13893,7 +13893,9 @@ in
 
   unixODBC = callPackage ../development/libraries/unixODBC { };
 
-  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {});
+  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {
+    libmysqlclient = libmysqlclient_2_3;
+  });
 
   ustr = callPackage ../development/libraries/ustr { };
 
@@ -14886,8 +14888,10 @@ in
 
   rpcbind = callPackage ../servers/rpcbind { };
 
-  libmysqlclient = mariadb-connector-c;
-  mariadb-connector-c = mariadb-connector-c_2_3;
+  libmysqlclient = libmysqlclient_3_1;
+  libmysqlclient_2_3 = mariadb-connector-c_2_3;
+  libmysqlclient_3_1 = mariadb-connector-c_3_1;
+  mariadb-connector-c = mariadb-connector-c_3_1;
   mariadb-connector-c_2_3 = callPackage ../servers/sql/mariadb/connector-c/2_3.nix { };
   mariadb-connector-c_3_1 = callPackage ../servers/sql/mariadb/connector-c/3_1.nix { };
 

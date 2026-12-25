From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.mariadb: fix driver path
Date: Fri, 25 Dec 2026 03:41:39 +0000
Message-ID: <607119.patch.41d6291faadf@nixpkgs.nixlore.dev>
In-Reply-To: <607119@nixpkgs.nixlore.dev>
References: <607119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607119/commits/41d6291faadf044348f7a70587c5d574ca24eb13
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Code Opus 5.5
---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index e36b2193282a..1c342363a961 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -90,6 +90,7 @@
       "-DODBC_LIB_DIR=${lib.getLib unixodbc}/lib"
       "-DODBC_INCLUDE_DIR=${lib.getDev unixodbc}/include"
       "-DWITH_OPENSSL=ON"
+      "-DINSTALL_LIBDIR=lib"
       # on darwin this defaults to ON but we want to build against unixodbc
       "-DWITH_IODBC=OFF"
     ]

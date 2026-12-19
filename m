From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.mariadb: provide krb5-config path explicitly
Date: Sat, 19 Dec 2026 20:03:33 +0000
Message-ID: <604781.patch.41f4e56f7d5c@nixpkgs.nixlore.dev>
In-Reply-To: <604781@nixpkgs.nixlore.dev>
References: <604781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604781/commits/41f4e56f7d5c64ec38b4798490bb67d1efe78734
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/357339098
---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index f51bff0d462b..e36b2193282a 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -92,6 +92,9 @@
       "-DWITH_OPENSSL=ON"
       # on darwin this defaults to ON but we want to build against unixodbc
       "-DWITH_IODBC=OFF"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DKRB5_CONFIG=${lib.getDev libkrb5}/bin/krb5-config"
     ];
 
     buildFlags = if stdenv.hostPlatform.isDarwin then [ "maodbc" ] else null;

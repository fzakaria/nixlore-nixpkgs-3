From: "Vladimir Still" <xstill@fi.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sqliteodbc: Tweak expression a bit.
Date: Sat, 26 Oct 2013 21:19:52 +0000
Message-ID: <1122.patch.84cfcdf8f3eb@nixpkgs.nixlore.dev>
In-Reply-To: <1122@nixpkgs.nixlore.dev>
References: <1122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1122/commits/84cfcdf8f3ebbac63af2152cacc3dbb5085b8090
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqliteodbc/default.nix | 1 +
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqliteodbc/default.nix b/pkgs/development/libraries/sqliteodbc/default.nix
index 1281e4a5f53a..d7f76178015a 100644
--- a/pkgs/development/libraries/sqliteodbc/default.nix
+++ b/pkgs/development/libraries/sqliteodbc/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation ({
     homepage = http://www.ch-werner.de/sqliteodbc/;
     description = "ODBC driver for SQLite";
     platforms = stdenv.lib.platforms.linux;
+    license = "BSD";
     maintainers = with stdenv.lib.maintainers; [ vlstill ];
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6e41fc4af71..bddf82c2377a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5625,7 +5625,7 @@ let
     inherit readline ncurses;
   });
 
-  sqliteodbc = lowPrio (callPackage ../development/libraries/sqliteodbc { });
+  sqliteodbc = callPackage ../development/libraries/sqliteodbc { };
 
   stfl = callPackage ../development/libraries/stfl {
     stdenv = if stdenv.isDarwin

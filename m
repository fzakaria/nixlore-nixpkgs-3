From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Tue, 22 May 2018 23:09:42 +0000
Message-ID: <40945.patch.f11f746e9941@nixpkgs.nixlore.dev>
In-Reply-To: <40945@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945/commits/f11f746e99410284ddb37d22b3c6c38b07df7dbe
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 71cdb3e89fac..93c4926a62a0 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -33,8 +33,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--disable-tcl"
     "--enable-threadsafe"
-    (optional interactive "--enable-readline")
-  ];
+  ] ++ optional interactive "--enable-readline";
 
   NIX_CFLAGS_COMPILE = [
     "-DSQLITE_ENABLE_COLUMN_METADATA"

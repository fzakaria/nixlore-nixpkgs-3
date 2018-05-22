From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Tue, 22 May 2018 23:09:43 +0000
Message-ID: <40945.patch.567d195ec3ed@nixpkgs.nixlore.dev>
In-Reply-To: <40945@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945/commits/567d195ec3ed6413b99397599df99e772f17191a
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 93c4926a62a0..341474326480 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
     ++ optionals interactive [ readline ncurses ];
 
   configureFlags = [
+    # Disables libtclsqlite.so, tcl is still required for the build itself:
     "--disable-tcl"
     "--enable-threadsafe"
   ] ++ optional interactive "--enable-readline";

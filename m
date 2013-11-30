From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] solved the gobject error message
Date: Sat, 30 Nov 2013 19:44:33 +0000
Message-ID: <1309.patch.568ac5680eec@nixpkgs.nixlore.dev>
In-Reply-To: <1309@nixpkgs.nixlore.dev>
References: <1309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1309/commits/568ac5680eecb3f3ca8fecdba075188d1b5efe8c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 3b55ae80bb7a..381fd26b0360 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, autoreconfHook, fetchurl }:
+{ stdenv, autoreconfHook, fetchurl, pkgconfig, gobjectIntrospection, glib }:
 
 stdenv.mkDerivation rec {
   name = "cjs";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "16iazd5h2z27v9jxs4a8imwls5c1c690wk7i05r5ds3c3r4nrsig";
   };
 
-  buildInputs = [ autoreconfHook ];
+  buildInputs = [ autoreconfHook pkgconfig gobjectIntrospection glib];
   
   patches = [./fix_configure_ac_gobject.patch]; 
   

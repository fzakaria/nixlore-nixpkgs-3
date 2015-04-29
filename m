From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] SDL: libcap is Linux only
Date: Wed, 29 Apr 2015 21:42:05 +0000
Message-ID: <7637.patch.b37d5864d61b@nixpkgs.nixlore.dev>
In-Reply-To: <7637@nixpkgs.nixlore.dev>
References: <7637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7637/commits/b37d5864d61b4b7fec38d77a4f929a3001298a30
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index 1e32a5985060..f23955228f75 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = let
     notMingw = !(stdenv ? cross) || stdenv.cross.libc != "msvcrt";
-  in [ libcap ]
+  in stdenv.lib.optional stdenv.isLinux libcap
     ++ (stdenv.lib.optional notMingw audiofile);
 
   nativeBuildInputs = [ pkgconfig ] ++

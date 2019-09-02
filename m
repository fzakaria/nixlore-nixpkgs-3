From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dqlite: 0.2.6 -> 1.0.0
Date: Mon, 02 Sep 2019 16:26:35 +0000
Message-ID: <67955.patch.f436253cdb53@nixpkgs.nixlore.dev>
In-Reply-To: <67955@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955/commits/f436253cdb538b06eb3b21bd2530e5ba06c7b260
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dqlite/default.nix | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/dqlite/default.nix b/pkgs/development/libraries/dqlite/default.nix
index 093abe085f0a..d99c49c2e08a 100644
--- a/pkgs/development/libraries/dqlite/default.nix
+++ b/pkgs/development/libraries/dqlite/default.nix
@@ -1,25 +1,34 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, libuv, sqlite-replication }:
+{ stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkgconfig
+, libuv
+, sqlite-replication
+, raft
+, libco
+}:
 
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
+let
   pname = "dqlite";
-  version = "0.2.6";
+  version = "1.0.0";
+
+in stdenv.mkDerivation {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "CanonicalLtd";
     repo = pname;
     rev = "v${version}";
-    sha256 = "13l7na5858v2ah1vim6lafmzajgkymfi5rd6bk14cm4vcnxc40wb";
+    sha256 = "0670c1c84lcf5vl3h6mlff00fz2fnm766bzlk526sjjzysx3zjya";
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
-  buildInputs = [ libuv sqlite-replication ];
+  buildInputs = [ libuv sqlite-replication raft libco ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Expose a SQLite database over the network and replicate it across a cluster of peers";
-    homepage = https://github.com/CanonicalLtd/dqlite/;
+    homepage = "https://github.com/CanonicalLtd/dqlite";
     license = licenses.asl20;
     maintainers = with maintainers; [ joko ];
     platforms = platforms.unix;

From: "Yorick" <yorickvanpelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] rocksdb: use stdenv.lib instead of lib
Date: Sun, 15 Apr 2018 09:26:20 +0000
Message-ID: <38958.patch.f2e16a647ac0@nixpkgs.nixlore.dev>
In-Reply-To: <38958@nixpkgs.nixlore.dev>
References: <38958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38958/commits/f2e16a647ac0d8cab315d805a86c3dbe57ef232b
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocksdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index ef39034f931b..bb0faf76be69 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib
+{ stdenv
 , fetchFromGitHub
 , fixDarwinDylibNames
 , which, perl
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     mv -vi $out/lib/${LIBNAME}.a $static/lib/
 
     install -d ''${!outputBin}/bin
-    install -D ${lib.concatStringsSep " " tools} ''${!outputBin}/bin
+    install -D ${stdenv.lib.concatStringsSep " " tools} ''${!outputBin}/bin
   '';
 
   enableParallelBuilding = true;

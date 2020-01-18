From: =?utf-8?q?Roman_Pla=CC=81s=CC=8Cil?= <me@rplasil.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leveldb: fix rpath setting on Darwin
Date: Sat, 18 Jan 2020 07:09:00 +0000
Message-ID: <77967.patch.1736b8202539@nixpkgs.nixlore.dev>
In-Reply-To: <77967@nixpkgs.nixlore.dev>
References: <77967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77967/commits/1736b82025395100a71c595c1603b822491be93d
X-GitHub-Login: Quiark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/leveldb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
index 17a754a027ab..49487fc1e5f8 100644
--- a/pkgs/development/libraries/leveldb/default.nix
+++ b/pkgs/development/libraries/leveldb/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = (stdenv.lib.optionalString stdenv.isDarwin ''
-    for file in out-shared/*.dylib*; do
-      install_name_tool -id $out/lib/$file $file
+    for file in out-shared/*.dylib.*.*; do
+      install_name_tool -id $out/lib/$(basename $file) $file
     done
   '') + # XXX consider removing above after transition to cmake in the next release
   "

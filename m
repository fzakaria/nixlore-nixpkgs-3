From: "link2xt" <link2xt@testrun.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.sqlcipher: fix installPhase
Date: Sat, 02 Jan 2027 04:37:43 +0000
Message-ID: <610431.patch.96406687a111@nixpkgs.nixlore.dev>
In-Reply-To: <610431@nixpkgs.nixlore.dev>
References: <610431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610431/commits/96406687a111106f5b1f691f317f3bc13c32b3d5
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails with `rename: not enough arguments`.
---
 pkgs/by-name/sq/sqlcipher/package.nix | 30 +++++++++++++++------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 0e668cdf1bf6..8b006818f86a 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -69,8 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/include/sqlite3.h $out/include/sqlcipher/sqlite3.h
     mv $out/include/sqlite3ext.h $out/include/sqlcipher/sqlite3ext.h
     mv $out/lib/lib{sqlite3,sqlcipher}.a
-    rm -f $out/lib/libsqlite3.0.dylib $out/lib/libsqlite3.dylib $out/lib/libsqlite3.so $out/lib/libsqlite3.so.0
-    rename libsqlite3 libsqlcipher $out/lib/libsqlite3*
     mv $out/lib/pkgconfig/{sqlite3,sqlcipher}.pc
     mv $out/share/man/man1/{sqlite3,sqlcipher}.1
     substituteInPlace $out/lib/pkgconfig/sqlcipher.pc \
@@ -78,17 +76,23 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-lz" "-lz -lcrypto" \
       --replace-fail "includedir}" "includedir}/sqlcipher"
   ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    f=$(echo $out/lib/libsqlcipher.*.dylib)
-    ln --symbolic --force "$f" $out/lib/libsqlcipher.0.dylib
-    ln --symbolic --force "$f" $out/lib/libsqlcipher.dylib
-    ln --symbolic --force "$f" $out/lib/libsqlite3.dylib
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    f=$(echo $out/lib/libsqlcipher.so.*)
-    ln --symbolic --force "$f" $out/lib/libsqlcipher.so.0
-    ln --symbolic --force "$f" $out/lib/libsqlcipher.so
-  '';
+  + lib.optionalString (!stdenv.hostPlatform.isStatic) (
+    ''
+      rm -f $out/lib/libsqlite3.0.dylib $out/lib/libsqlite3.dylib $out/lib/libsqlite3.so $out/lib/libsqlite3.so.0
+      rename libsqlite3 libsqlcipher $out/lib/libsqlite3*
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      f=$(echo $out/lib/libsqlcipher.*.dylib)
+      ln --symbolic --force "$f" $out/lib/libsqlcipher.0.dylib
+      ln --symbolic --force "$f" $out/lib/libsqlcipher.dylib
+      ln --symbolic --force "$f" $out/lib/libsqlite3.dylib
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      f=$(echo $out/lib/libsqlcipher.so.*)
+      ln --symbolic --force "$f" $out/lib/libsqlcipher.so.0
+      ln --symbolic --force "$f" $out/lib/libsqlcipher.so
+    ''
+  );
 
   meta = {
     changelog = "https://github.com/sqlcipher/sqlcipher/blob/${finalAttrs.src.rev}/CHANGELOG.md";

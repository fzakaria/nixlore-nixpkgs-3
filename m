From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] zlib: Build in various ways for Windows
Date: Thu, 31 Oct 2019 13:31:21 +0000
Message-ID: <72366.patch.599ae145ed37@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/599ae145ed3768d4346d9e5fc8414ef91277a003
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zlib/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index da8aac5229b6..6f468e6f4dc7 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -108,8 +108,17 @@ stdenv.mkDerivation (rec {
 
   makeFlags = [
     "PREFIX=${stdenv.cc.targetPrefix}"
-  ] ++ lib.optionals (stdenv.hostPlatform.libc == "msvcrt") [
+  ] ++ lib.optionals (stdenv.hostPlatform.isWindows) [
     "-f" "win32/Makefile.gcc"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "RC=${stdenv.cc.targetPrefix}windres"
+  ] ++ lib.optionals (stdenv.hostPlatform.isWindows && (! stdenv.hostPlatform.isMinGW) && stdenv.hostPlatform.useLLVM or false) [
+    "LDFLAGS=-loldnames" # so POSIX names work
+  ] ++ lib.optionals (false /* stdenv.hostPlatform.isWindows && stdenv.hostPlatform.useLLVM */) [
+    "-f" "win32/Makefile.msc"
+    "CC=${stdenv.cc.targetPrefix}clang-cl"
+    "AR=${stdenv.cc.bintools.targetPrefix}llvm-lib"
+    "RC=${stdenv.cc.bintools.targetPrefix}llvm-rc"
   ] ++ lib.optionals shared [
     # Note that as of writing (zlib 1.2.11), this flag only has an effect
     # for Windows as it is specific to `win32/Makefile.gcc`.

From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/80] redis: enable cross-compilation
Date: Thu, 23 May 2019 20:55:01 +0000
Message-ID: <61972.patch.4516bc266b0c@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/4516bc266b0c68e3e4fdc83642e12b152cec1eda
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index ab2ff85939f6..d89c627f5d86 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lua }:
+{ stdenv, lib, fetchurl, lua, buildPackages }:
 
 stdenv.mkDerivation rec {
   version = "4.0.11";
@@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
     sha256 = "1fqvxlpaxr80iykyvpf1fia8rxh4zz8paf5nnjncsssqwwxfflzw";
   };
 
+  patchPhase = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    substituteInPlace deps/hiredis/Makefile --replace "STLIB_MAKE_CMD=ar" "STLIB_MAKE_CMD=${buildPackages.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}ar"
+    substituteInPlace deps/lua/Makefile --replace ranlib "${buildPackages.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}ranlib"
+    substituteInPlace deps/lua/src/Makefile \
+         --replace ranlib "${buildPackages.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}ranlib"
+    substituteInPlace deps/Makefile --replace "AR=ar" "AR=${buildPackages.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}ar" \
+         --replace "cd jemalloc && ./configure" "cd jemalloc && ./configure --host=${stdenv.cc.targetPrefix}"
+  '';
+
   buildInputs = [ lua ];
   makeFlags = "PREFIX=$(out)";
 

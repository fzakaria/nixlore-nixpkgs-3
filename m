From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdrm: cleanup commented-out darwin bits
Date: Thu, 11 Oct 2018 15:40:05 +0000
Message-ID: <48218.patch.590e75e67c1f@nixpkgs.nixlore.dev>
In-Reply-To: <48218@nixpkgs.nixlore.dev>
References: <48218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48218/commits/590e75e67c1ff2553b6b468005314cc67ccf29b1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdrm/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index ab3ecc3ee93a..c72b3aa37c9b 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -22,13 +22,9 @@ stdenv.mkDerivation rec {
     done
   '';
 
-#  preConfigure = stdenv.lib.optionalString stdenv.isDarwin
-#    "echo : \\\${ac_cv_func_clock_gettime=\'yes\'} > config.cache";
-#
   mesonFlags = [ "-Dinstall-test-programs=true" ]
     ++ stdenv.lib.optionals (stdenv.isAarch32 || stdenv.isAarch64)
       [ "-Dtegra=true" "-Detnaviv=true" ]
-    #++ stdenv.lib.optional stdenv.isDarwin "-C"
     ++ stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-Dintel=false"
     ;
 

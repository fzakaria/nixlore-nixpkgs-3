From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] REVERT ME HACK HACK HACK HACK HACK REVERT ME
Date: Sun, 25 Oct 2026 06:38:05 +0000
Message-ID: <578642.patch.72afcf0943e1@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/72afcf0943e16175529d7e13cfef759f8f04f525
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-flags.sh | 4 ----
 pkgs/build-support/cc-wrapper/default.nix  | 2 +-
 pkgs/by-name/au/autogen/package.nix        | 1 +
 pkgs/by-name/ex/exiv2/package.nix          | 1 +
 pkgs/by-name/gp/gpgme/package.nix          | 1 +
 pkgs/by-name/le/leancrypto/package.nix     | 3 ++-
 pkgs/by-name/li/libselinux/package.nix     | 2 +-
 pkgs/by-name/li/libuv/package.nix          | 4 ++--
 pkgs/by-name/un/unzip/package.nix          | 2 +-
 9 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 340fdd8e5dc6..4b9f71af4eab 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -51,10 +51,6 @@ if [ -e @out@/nix-support/cc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
-if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags-before ]; then
-    NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
-fi
-
 if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 4480c90c3fb3..cc137607278a 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -787,7 +787,7 @@ stdenvNoCC.mkDerivation {
       # comment here. It would be so embarrassing. Seriously, do you
       # want this to end up in the Git log for all of eternity?
       + optionalString (targetPlatform.libc == "glibc" && targetPlatform.is32bit) ''
-        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/libc-cflags-before
+        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/cc-cflags-before
       ''
     )
 
diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index 43afba5f4232..d483d4f897d7 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     # If you are curious about the number 78, it has been cargo-culted from
     # Debian: https://salsa.debian.org/debian/autogen/-/blob/master/debian/rules#L21
     "--enable-timeout=78"
+    "CFLAGS=-D_FILE_OFFSET_BITS=64"
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # the configure check for regcomp wants to run a host program
diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 3a21e9fca89f..e2c66494f534 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  env.NIX_CFLAGS_COMPILE = "";
   nativeBuildInputs = [
     cmake
     doxygen
diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index 6a6657681d7c..6f2c2f627183 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   # fit in the limit. https://github.com/NixOS/nix/pull/1085
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
 
+  env.NIX_CFLAGS_COMPILE = "";
   enableParallelBuilding = true;
 
   # prevent tests from being run during the buildPhase
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 46aff3c8c94f..5fa20f6b9479 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -84,7 +84,8 @@ stdenv.mkDerivation rec {
     doxygen
   ];
 
-  doCheck = true;
+  # EXCEPTIONALLY slow on 32-bit
+  doCheck = !stdenv.hostPlatform.is32bit;
 
   __structuredAttrs = true;
 
diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 545fb2a8dcfe..e628f0486a38 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error";
+    NIX_CFLAGS_COMPILE = "-Wno-error -D_FILE_OFFSET_BITS=64";
   }
   //
     lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index 0fe6b3247d7b..bbb7491ffeef 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AC1LS6PfieP8IjGhoIwm0WcLNIsUgULyP7V4HuvSqbg=";
   };
 
-  patches = [
-    # fix tests on i686
+  # fix tests on i686
+  ${if stdenv.hostPlatform.is32bit then "patches" else null} = [
     (fetchpatch {
       url = "https://github.com/ptlomholt/libuv/commit/ae6475b807818a35d88ff09ad0a949489415d222.diff";
       hash = "sha256-GepQjdILmTE42htyxCqbwutvgvTLSEGm7DNve4ENh9I=";
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index be9bc672f589..c1f3d9b7812d 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "LOCAL_UNZIP=-DNO_LCHMOD" ];
 
   preConfigure = ''
-    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@' unix/Makefile
+    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC -DLARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 $(LOC)"@' unix/Makefile
   '';
 
   installFlags = [
